import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../data/words_data.dart';
import '../l10n/app_localizations.dart';
import '../services/auth_service.dart';
import '../services/progress_service.dart';
import '../services/streak_service.dart';
import '../services/achievement_service.dart';
import '../services/analytics_service.dart';
import '../services/tts_service.dart';
import 'flashcard_screen.dart';
import 'language_selection_screen.dart';
import 'stats_screen.dart';

class HomeScreen extends StatefulWidget {
  final ProgressService progressService;
  final StreakService streakService;
  final AchievementService achievementService;
  final AnalyticsService? analyticsService;

  const HomeScreen({
    super.key,
    required this.progressService,
    required this.streakService,
    required this.achievementService,
    this.analyticsService,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TtsService _tts = TtsService();
  late Map<int, WordProgress> _progress;
  late String _langCode;
  late AppLocalizations t;

  @override
  void initState() {
    super.initState();
    _progress = widget.progressService.loadProgress();
    _langCode = widget.progressService.selectedLanguage;
    t = AppLocalizations.of(_langCode);
    widget.analyticsService?.screenOpened('home');
  }

  void _refresh() {
    setState(() {
      _progress = widget.progressService.loadProgress();
    });
  }

  SupportedLanguage get _currentLang =>
      supportedLanguages.firstWhere((l) => l.code == _langCode,
          orElse: () => supportedLanguages.first);

  int get _learnedCount => _progress.values.where((p) => p.box >= 3).length;
  int get _inProgressCount =>
      _progress.values.where((p) => p.box > 0 && p.box < 3).length;
  int get _newCount => 100 - _learnedCount - _inProgressCount;

  int get _dueCount {
    int count = 0;
    for (final word in wordsList) {
      final wp = widget.progressService.getWordProgress(_progress, word.id);
      if (wp.isDueForReview && wp.correctCount > 0) count++;
    }
    return count;
  }

  String get _personalizedMessage {
    final learned = _learnedCount;
    final streak = widget.streakService.currentStreak;

    if (learned == 0) return t.msgFirstWord;
    if (learned == 100) return t.msgAllDone;

    final remaining = 100 - learned;
    final rate = streak > 0 ? (learned / streak).ceil() : 3;
    final daysLeft = rate > 0 ? (remaining / rate).ceil() : remaining;

    if (streak >= 7) return t.msgStreakPace(streak, daysLeft);
    if (streak >= 3) return t.msgGreatStreak(remaining);
    if (learned >= 50) return t.msgHalfway(remaining);
    if (learned >= 20) return t.msgWeekProgress(learned);
    return t.msgFoundation(learned);
  }

  Future<void> _startLearning(StudyMode mode) async {
    widget.analyticsService?.lessonStarted(mode.name);
    widget.analyticsService?.buttonClicked('start_${mode.name}');
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => FlashcardScreen(
          progressService: widget.progressService,
          streakService: widget.streakService,
          achievementService: widget.achievementService,
          analyticsService: widget.analyticsService,
          mode: mode,
        ),
      ),
    );
    _refresh();
  }

  @override
  void dispose() {
    _tts.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final streak = widget.streakService.currentStreak;
    final dailyWord = widget.streakService.getDailyWord();
    final dueCount = _dueCount;
    final sessions = widget.streakService.totalSessions;
    final unlockedAchievements = widget.achievementService.unlockedCount;

    return Scaffold(
      appBar: AppBar(
        title: Text(t.appName),
        centerTitle: true,
        actions: [
          TextButton.icon(
            onPressed: () {
              widget.analyticsService?.buttonClicked('change_language');
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (_) => LanguageSelectionScreen(
                    progressService: widget.progressService,
                    streakService: widget.streakService,
                    achievementService: widget.achievementService,
                  ),
                ),
              );
            },
            icon: Text(_currentLang.flag, style: const TextStyle(fontSize: 20)),
            label: Text(_currentLang.nativeName),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _personalizedMessage,
                style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 16),

            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildMiniStat(streak > 0 ? '🔥' : '💤', '$streak', t.streak, streak >= 3 ? Colors.orange : Colors.grey),
                        _buildMiniStat('📚', '$sessions', t.sessions, Colors.blue),
                        _buildMiniStat('🏆', '$unlockedAchievements/${allAchievements.length}', t.awards, Colors.amber),
                      ],
                    ),
                    const Divider(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(t.wordsProgress(_learnedCount), style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: LinearProgressIndicator(value: _learnedCount / 100, minHeight: 10, backgroundColor: Colors.grey[200]),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildStatChip('$_learnedCount', t.learned, Colors.green),
                        _buildStatChip('$_inProgressCount', t.learning, Colors.orange),
                        _buildStatChip('$_newCount', t.newWord, Colors.grey),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  _tts.speak(dailyWord.english);
                  widget.analyticsService?.dailyWordViewed(dailyWord.english);
                },
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(color: theme.colorScheme.primaryContainer, borderRadius: BorderRadius.circular(12)),
                        child: const Text('✨', style: TextStyle(fontSize: 24)),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(t.wordOfTheDay, style: TextStyle(fontSize: 12, color: Colors.grey[600], fontWeight: FontWeight.w500)),
                            const SizedBox(height: 4),
                            Text(dailyWord.english, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                            Text('${dailyWord.transcription} — ${dailyWord.getTranslation(_langCode)}', style: TextStyle(fontSize: 14, color: Colors.grey[600])),
                          ],
                        ),
                      ),
                      Icon(Icons.volume_up, color: theme.colorScheme.primary),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            SizedBox(
              height: 60,
              child: FilledButton.icon(
                onPressed: () => _startLearning(dueCount > 0 ? StudyMode.review : StudyMode.newWords),
                icon: Icon(dueCount > 0 ? Icons.refresh : Icons.school, size: 28),
                label: Text(
                  dueCount > 0 ? t.reviewWords(dueCount) : (_learnedCount == 0 ? t.startLearning : t.learnNewWords),
                  style: const TextStyle(fontSize: 18),
                ),
                style: FilledButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
              ),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                if (dueCount > 0)
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: OutlinedButton.icon(
                        onPressed: () => _startLearning(StudyMode.newWords),
                        icon: const Icon(Icons.school, size: 20),
                        label: Text(t.newWords),
                        style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                      ),
                    ),
                  ),
                if (dueCount > 0) const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        widget.analyticsService?.buttonClicked('all_words');
                        await Navigator.of(context).push(MaterialPageRoute(builder: (_) => StatsScreen(progressService: widget.progressService)));
                        _refresh();
                      },
                      icon: const Icon(Icons.list_alt, size: 20),
                      label: Text(t.allWords),
                      style: OutlinedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            if (widget.streakService.isStreakAtRisk)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.orange.withValues(alpha: 0.3)),
                ),
                child: Row(
                  children: [
                    const Text('⚠️', style: TextStyle(fontSize: 20)),
                    const SizedBox(width: 12),
                    Expanded(child: Text(t.streakAtRisk(streak), style: TextStyle(color: Colors.orange[800], fontWeight: FontWeight.w500))),
                  ],
                ),
              ),

            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () async {
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: Text(t.resetProgress),
                        content: Text(t.resetProgressConfirm),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(t.cancel)),
                          TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(t.reset, style: const TextStyle(color: Colors.red))),
                        ],
                      ),
                    );
                    if (confirmed == true) {
                      widget.analyticsService?.buttonClicked('reset_progress_confirmed');
                      await widget.progressService.resetProgress();
                      _refresh();
                    }
                  },
                  child: Text(t.reset, style: TextStyle(color: Colors.grey[400], fontSize: 13)),
                ),
                _buildAccountButton(),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniStat(String emoji, String value, String label, Color color) {
    return Column(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 24)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: TextStyle(fontSize: 11, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildStatChip(String value, String label, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        Text(label, style: TextStyle(fontSize: 11, color: Colors.grey[600])),
      ],
    );
  }

  Widget _buildAccountButton() {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return const SizedBox.shrink();
    return TextButton.icon(
      onPressed: () async {
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(t.signOutQuestion),
            content: Text(t.signedInAs(user.email ?? 'user')),
            actions: [
              TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(t.cancel)),
              TextButton(onPressed: () => Navigator.pop(ctx, true), child: Text(t.signOut)),
            ],
          ),
        );
        if (confirmed == true) {
          widget.analyticsService?.buttonClicked('sign_out');
          await AuthService().signOut();
        }
      },
      icon: const Icon(Icons.logout, size: 14),
      label: Text(t.signOut, style: TextStyle(color: Colors.grey[400], fontSize: 13)),
    );
  }
}
