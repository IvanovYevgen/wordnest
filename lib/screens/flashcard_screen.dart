import 'package:flutter/material.dart';
import 'package:flip_card/flip_card.dart';
import '../data/words_data.dart';
import '../l10n/app_localizations.dart';
import '../models/word.dart';
import '../services/progress_service.dart';
import '../services/streak_service.dart';
import '../services/achievement_service.dart';
import '../services/analytics_service.dart';
import '../services/tts_service.dart';
import '../widgets/celebration_overlay.dart';

enum StudyMode { newWords, review }

class FlashcardScreen extends StatefulWidget {
  final ProgressService progressService;
  final StreakService streakService;
  final AchievementService achievementService;
  final AnalyticsService? analyticsService;
  final StudyMode mode;

  const FlashcardScreen({
    super.key,
    required this.progressService,
    required this.streakService,
    required this.achievementService,
    this.analyticsService,
    required this.mode,
  });

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  final TtsService _tts = TtsService();
  late Map<int, WordProgress> _progress;
  late String _langCode;
  late AppLocalizations t;
  late List<Word> _studyWords;
  int _currentIndex = 0;
  final GlobalKey<FlipCardState> _cardKey = GlobalKey<FlipCardState>();
  bool _isFinished = false;
  int _sessionCorrect = 0;
  int _sessionWrong = 0;
  late DateTime _sessionStart;

  @override
  void initState() {
    super.initState();
    _progress = widget.progressService.loadProgress();
    _langCode = widget.progressService.selectedLanguage;
    t = AppLocalizations.of(_langCode);
    _sessionStart = DateTime.now();
    _buildStudyList();
    widget.analyticsService?.screenOpened('flashcard_${widget.mode.name}');
  }

  void _buildStudyList() {
    if (widget.mode == StudyMode.newWords) {
      _studyWords = wordsList.where((w) {
        final wp = widget.progressService.getWordProgress(_progress, w.id);
        return wp.box == 0 && wp.correctCount == 0;
      }).take(10).toList();
      if (_studyWords.isEmpty) {
        _studyWords = wordsList.where((w) {
          final wp = widget.progressService.getWordProgress(_progress, w.id);
          return wp.box == 0;
        }).take(10).toList();
      }
    } else {
      _studyWords = wordsList.where((w) {
        final wp = widget.progressService.getWordProgress(_progress, w.id);
        return wp.isDueForReview && wp.correctCount > 0;
      }).toList();
      _studyWords.shuffle();
      if (_studyWords.length > 20) _studyWords = _studyWords.sublist(0, 20);
    }
    if (_studyWords.isEmpty) _isFinished = true;
  }

  void _markAndNext(bool correct) async {
    final word = _studyWords[_currentIndex];
    widget.analyticsService?.buttonClicked(correct ? 'know_it' : 'dont_know');
    if (correct) {
      widget.progressService.markCorrect(_progress, word.id);
      _sessionCorrect++;
      final wp = widget.progressService.getWordProgress(_progress, word.id);
      if (wp.box >= 3) {
        widget.analyticsService?.wordLearned(word.id, word.english);
      }
    } else {
      widget.progressService.markWrong(_progress, word.id);
      _sessionWrong++;
    }
    await widget.progressService.saveProgress(_progress);

    if (mounted && correct) {
      final wp = widget.progressService.getWordProgress(_progress, word.id);
      final msg = wp.box >= 3 ? t.wordMastered(word.english) : t.wordLevel(word.english, wp.box);
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg), duration: const Duration(milliseconds: 800), behavior: SnackBarBehavior.floating, margin: const EdgeInsets.only(bottom: 80, left: 16, right: 16)),
      );
    }

    setState(() {
      if (_currentIndex < _studyWords.length - 1) {
        _currentIndex++;
        if (_cardKey.currentState?.isFront == false) _cardKey.currentState?.toggleCard();
      } else {
        _isFinished = true;
        _onSessionComplete();
      }
    });
  }

  Future<void> _onSessionComplete() async {
    final newStreak = await widget.streakService.recordActivity();
    await widget.streakService.recordSession();
    final elapsed = DateTime.now().difference(_sessionStart).inSeconds;
    await widget.streakService.addTime(elapsed);
    final learnedCount = _progress.values.where((p) => p.box >= 3).length;

    widget.analyticsService?.lessonCompleted(widget.mode.name, _sessionCorrect, _sessionWrong);
    widget.analyticsService?.streakUpdated(newStreak);
    widget.analyticsService?.setWordsLearned(learnedCount);

    final newAchievements = await widget.achievementService.checkAchievements(
      learnedWords: learnedCount, streak: newStreak, sessions: widget.streakService.totalSessions,
    );
    if (mounted && newAchievements.isNotEmpty) {
      for (final a in newAchievements) {
        widget.analyticsService?.achievementReached(a.type.name);
        await showCelebration(context, icon: a.icon, title: a.title, subtitle: a.description);
      }
    }
  }

  @override
  void dispose() {
    _tts.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_isFinished) {
      final learnedCount = _progress.values.where((p) => p.box >= 3).length;
      return Scaffold(
        appBar: AppBar(title: Text(t.sessionComplete)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(_studyWords.isEmpty ? Icons.emoji_events : Icons.check_circle, size: 80, color: Colors.green),
                const SizedBox(height: 24),
                Text(
                  _studyWords.isEmpty
                      ? (widget.mode == StudyMode.newWords ? t.allWordsStarted : t.noWordsDue)
                      : t.greatJob,
                  style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                if (_studyWords.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _buildResultStat('$_sessionCorrect', t.correct, Colors.green),
                              _buildResultStat('$_sessionWrong', t.wrong, Colors.red),
                              _buildResultStat('${_studyWords.length}', t.total, Colors.blue),
                            ],
                          ),
                          const Divider(height: 24),
                          Text(t.wordsMastered(learnedCount), style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500)),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(value: learnedCount / 100, minHeight: 8, backgroundColor: Colors.grey[200]),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 32),
                FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(t.backToHome)),
              ],
            ),
          ),
        ),
      );
    }

    final word = _studyWords[_currentIndex];
    final wp = widget.progressService.getWordProgress(_progress, word.id);

    return Scaffold(
      appBar: AppBar(
        title: Text('${_currentIndex + 1} / ${_studyWords.length}'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                widget.mode == StudyMode.newWords ? t.newMode : t.reviewMode,
                style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(value: (_currentIndex + 1) / _studyWords.length, minHeight: 6),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(t.level(wp.box), style: TextStyle(color: Colors.grey[600])),
                const SizedBox(width: 8),
                ...List.generate(5, (i) => Container(
                  width: 12, height: 12,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(shape: BoxShape.circle, color: i <= wp.box ? theme.colorScheme.primary : Colors.grey[300]),
                )),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.65,
              child: FlipCard(
                key: _cardKey,
                direction: FlipDirection.HORIZONTAL,
                front: _buildCardFace(context, child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(word.category, style: TextStyle(fontSize: 14, color: Colors.grey[500], fontWeight: FontWeight.w500)),
                    const SizedBox(height: 16),
                    Text(word.english, style: const TextStyle(fontSize: 42, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Text(word.transcription, style: TextStyle(fontSize: 22, color: Colors.grey[600])),
                    const SizedBox(height: 20),
                    IconButton.filled(onPressed: () => _tts.speak(word.english), icon: const Icon(Icons.volume_up, size: 32), style: IconButton.styleFrom(padding: const EdgeInsets.all(16))),
                    const SizedBox(height: 24),
                    Text(t.tapToSee, style: TextStyle(fontSize: 14, color: Colors.grey[400])),
                  ],
                )),
                back: _buildCardFace(context, color: theme.colorScheme.primaryContainer, child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(word.english, style: TextStyle(fontSize: 28, fontWeight: FontWeight.w500, color: Colors.grey[600])),
                    const SizedBox(height: 8),
                    Text(word.transcription, style: TextStyle(fontSize: 18, color: Colors.grey[500])),
                    const Divider(height: 32),
                    Text(word.getTranslation(_langCode), style: const TextStyle(fontSize: 38, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                    const SizedBox(height: 20),
                    IconButton.filled(onPressed: () => _tts.speak(word.english), icon: const Icon(Icons.volume_up, size: 28)),
                    const SizedBox(height: 16),
                    Text(t.tapToFlip, style: TextStyle(fontSize: 14, color: Colors.grey[400])),
                  ],
                )),
              ),
            ),
            const SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 56,
                    child: OutlinedButton.icon(
                      onPressed: () => _markAndNext(false),
                      icon: const Icon(Icons.close, color: Colors.red),
                      label: Text(t.dontKnow, style: const TextStyle(fontSize: 16, color: Colors.red)),
                      style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.red), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: SizedBox(
                    height: 56,
                    child: FilledButton.icon(
                      onPressed: () => _markAndNext(true),
                      icon: const Icon(Icons.check),
                      label: Text(t.knowIt, style: const TextStyle(fontSize: 16)),
                      style: FilledButton.styleFrom(backgroundColor: Colors.green, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardFace(BuildContext context, {required Widget child, Color? color}) {
    return Card(elevation: 8, color: color, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(padding: const EdgeInsets.all(24), child: Center(child: child)));
  }

  Widget _buildResultStat(String value, String label, Color color) {
    return Column(children: [
      Text(value, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: color)),
      Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
    ]);
  }
}
