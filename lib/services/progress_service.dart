import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class WordProgress {
  int correctCount;
  int wrongCount;
  int box; // Leitner box 0-4
  DateTime? lastReviewed;

  WordProgress({
    this.correctCount = 0,
    this.wrongCount = 0,
    this.box = 0,
    this.lastReviewed,
  });

  Map<String, dynamic> toJson() => {
        'correctCount': correctCount,
        'wrongCount': wrongCount,
        'box': box,
        'lastReviewed': lastReviewed?.toIso8601String(),
      };

  factory WordProgress.fromJson(Map<String, dynamic> json) => WordProgress(
        correctCount: json['correctCount'] ?? 0,
        wrongCount: json['wrongCount'] ?? 0,
        box: json['box'] ?? 0,
        lastReviewed: json['lastReviewed'] != null
            ? DateTime.parse(json['lastReviewed'])
            : null,
      );

  bool get isDueForReview {
    if (lastReviewed == null) return true;
    final intervals = [0, 1, 3, 7, 14]; // days per box
    final daysSince = DateTime.now().difference(lastReviewed!).inDays;
    return daysSince >= intervals[box.clamp(0, 4)];
  }
}

class ProgressService {
  static const _key = 'word_progress';
  static const _langKey = 'selected_language';

  final SharedPreferences _prefs;

  ProgressService(this._prefs);

  static Future<ProgressService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return ProgressService(prefs);
  }

  Map<int, WordProgress> loadProgress() {
    final data = _prefs.getString(_key);
    if (data == null) return {};
    final map = jsonDecode(data) as Map<String, dynamic>;
    return map.map(
      (key, value) => MapEntry(
        int.parse(key),
        WordProgress.fromJson(value as Map<String, dynamic>),
      ),
    );
  }

  Future<void> saveProgress(Map<int, WordProgress> progress) async {
    final map = progress.map(
      (key, value) => MapEntry(key.toString(), value.toJson()),
    );
    await _prefs.setString(_key, jsonEncode(map));
  }

  WordProgress getWordProgress(Map<int, WordProgress> progress, int wordId) {
    return progress[wordId] ?? WordProgress();
  }

  void markCorrect(Map<int, WordProgress> progress, int wordId) {
    final wp = getWordProgress(progress, wordId);
    wp.correctCount++;
    wp.box = (wp.box + 1).clamp(0, 4);
    wp.lastReviewed = DateTime.now();
    progress[wordId] = wp;
  }

  void markWrong(Map<int, WordProgress> progress, int wordId) {
    final wp = getWordProgress(progress, wordId);
    wp.wrongCount++;
    wp.box = 0;
    wp.lastReviewed = DateTime.now();
    progress[wordId] = wp;
  }

  bool get hasChosenLanguage => _prefs.containsKey(_langKey);

  String get selectedLanguage => _prefs.getString(_langKey) ?? 'ru';

  Future<void> setSelectedLanguage(String code) async {
    await _prefs.setString(_langKey, code);
  }

  int get learnedCount {
    final progress = loadProgress();
    return progress.values.where((p) => p.box >= 3).length;
  }

  Future<void> resetProgress() async {
    await _prefs.remove(_key);
  }
}
