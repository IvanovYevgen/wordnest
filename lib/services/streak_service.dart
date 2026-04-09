import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/words_data.dart';
import '../models/word.dart';

class StreakService {
  static const _streakKey = 'streak_count';
  static const _lastActiveKey = 'last_active_date';
  static const _dailyWordKey = 'daily_word_date';
  static const _dailyWordIdKey = 'daily_word_id';
  static const _totalSessionsKey = 'total_sessions';
  static const _totalTimeKey = 'total_time_seconds';

  final SharedPreferences _prefs;

  StreakService(this._prefs);

  // --- Streak ---

  int get currentStreak => _prefs.getInt(_streakKey) ?? 0;

  String? get _lastActiveDate => _prefs.getString(_lastActiveKey);

  bool get hasActivityToday {
    final last = _lastActiveDate;
    if (last == null) return false;
    return last == _todayString;
  }

  /// Call when user completes a learning action.
  /// Returns the new streak count.
  Future<int> recordActivity() async {
    final today = _todayString;
    final last = _lastActiveDate;

    if (last == today) return currentStreak; // already recorded today

    int streak = currentStreak;

    if (last == _yesterdayString) {
      streak++;
    } else if (last == null) {
      streak = 1;
    } else {
      streak = 1; // streak broken
    }

    await _prefs.setInt(_streakKey, streak);
    await _prefs.setString(_lastActiveKey, today);
    return streak;
  }

  bool get isStreakAtRisk {
    final last = _lastActiveDate;
    if (last == null) return false;
    return last == _yesterdayString && !hasActivityToday;
  }

  // --- Daily Word ---

  Word getDailyWord() {
    final today = _todayString;
    final savedDate = _prefs.getString(_dailyWordKey);
    final savedId = _prefs.getInt(_dailyWordIdKey);

    if (savedDate == today && savedId != null) {
      return wordsList.firstWhere((w) => w.id == savedId,
          orElse: () => wordsList.first);
    }

    // Generate new daily word based on date seed
    final seed = today.hashCode;
    final random = Random(seed);
    final word = wordsList[random.nextInt(wordsList.length)];

    _prefs.setString(_dailyWordKey, today);
    _prefs.setInt(_dailyWordIdKey, word.id);

    return word;
  }

  // --- Sessions ---

  int get totalSessions => _prefs.getInt(_totalSessionsKey) ?? 0;

  Future<void> recordSession() async {
    await _prefs.setInt(_totalSessionsKey, totalSessions + 1);
  }

  // --- Total Time ---

  int get totalTimeSeconds => _prefs.getInt(_totalTimeKey) ?? 0;

  Future<void> addTime(int seconds) async {
    await _prefs.setInt(_totalTimeKey, totalTimeSeconds + seconds);
  }

  // --- Helpers ---

  String get _todayString {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  String get _yesterdayString {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return '${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')}';
  }
}
