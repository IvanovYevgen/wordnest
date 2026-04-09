import 'package:shared_preferences/shared_preferences.dart';

enum AchievementType {
  firstWord,
  tenWords,
  twentyWords,
  fiftyWords,
  allWords,
  streak3,
  streak7,
  streak14,
  streak30,
  firstSession,
  fiveSessions,
  tenSessions,
}

class Achievement {
  final AchievementType type;
  final String title;
  final String description;
  final String icon;
  final int requirement;

  const Achievement({
    required this.type,
    required this.title,
    required this.description,
    required this.icon,
    required this.requirement,
  });
}

const List<Achievement> allAchievements = [
  Achievement(
    type: AchievementType.firstWord,
    title: 'First Step',
    description: 'Learn your first word',
    icon: '🌱',
    requirement: 1,
  ),
  Achievement(
    type: AchievementType.tenWords,
    title: 'Getting Started',
    description: 'Learn 10 words',
    icon: '📚',
    requirement: 10,
  ),
  Achievement(
    type: AchievementType.twentyWords,
    title: 'Word Collector',
    description: 'Learn 20 words',
    icon: '🎯',
    requirement: 20,
  ),
  Achievement(
    type: AchievementType.fiftyWords,
    title: 'Half Way There',
    description: 'Learn 50 words',
    icon: '🚀',
    requirement: 50,
  ),
  Achievement(
    type: AchievementType.allWords,
    title: 'Word Master',
    description: 'Learn all 100 words',
    icon: '👑',
    requirement: 100,
  ),
  Achievement(
    type: AchievementType.streak3,
    title: 'On Fire',
    description: '3-day streak',
    icon: '🔥',
    requirement: 3,
  ),
  Achievement(
    type: AchievementType.streak7,
    title: 'Week Warrior',
    description: '7-day streak',
    icon: '⚡',
    requirement: 7,
  ),
  Achievement(
    type: AchievementType.streak14,
    title: 'Unstoppable',
    description: '14-day streak',
    icon: '💎',
    requirement: 14,
  ),
  Achievement(
    type: AchievementType.streak30,
    title: 'Legend',
    description: '30-day streak',
    icon: '🏆',
    requirement: 30,
  ),
  Achievement(
    type: AchievementType.firstSession,
    title: 'Hello World',
    description: 'Complete your first session',
    icon: '👋',
    requirement: 1,
  ),
  Achievement(
    type: AchievementType.fiveSessions,
    title: 'Regular',
    description: 'Complete 5 sessions',
    icon: '📖',
    requirement: 5,
  ),
  Achievement(
    type: AchievementType.tenSessions,
    title: 'Dedicated',
    description: 'Complete 10 sessions',
    icon: '🎓',
    requirement: 10,
  ),
];

class AchievementService {
  static const _unlockedKey = 'unlocked_achievements';

  final SharedPreferences _prefs;

  AchievementService(this._prefs);

  Set<String> get unlockedIds {
    final list = _prefs.getStringList(_unlockedKey) ?? [];
    return list.toSet();
  }

  bool isUnlocked(AchievementType type) {
    return unlockedIds.contains(type.name);
  }

  int get unlockedCount => unlockedIds.length;

  /// Check all achievements and return newly unlocked ones.
  Future<List<Achievement>> checkAchievements({
    required int learnedWords,
    required int streak,
    required int sessions,
  }) async {
    final newlyUnlocked = <Achievement>[];
    final current = unlockedIds;

    for (final a in allAchievements) {
      if (current.contains(a.type.name)) continue;

      bool earned = false;
      switch (a.type) {
        case AchievementType.firstWord:
        case AchievementType.tenWords:
        case AchievementType.twentyWords:
        case AchievementType.fiftyWords:
        case AchievementType.allWords:
          earned = learnedWords >= a.requirement;
          break;
        case AchievementType.streak3:
        case AchievementType.streak7:
        case AchievementType.streak14:
        case AchievementType.streak30:
          earned = streak >= a.requirement;
          break;
        case AchievementType.firstSession:
        case AchievementType.fiveSessions:
        case AchievementType.tenSessions:
          earned = sessions >= a.requirement;
          break;
      }

      if (earned) {
        current.add(a.type.name);
        newlyUnlocked.add(a);
      }
    }

    if (newlyUnlocked.isNotEmpty) {
      await _prefs.setStringList(_unlockedKey, current.toList());
    }

    return newlyUnlocked;
  }
}
