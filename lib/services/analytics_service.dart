import 'package:firebase_analytics/firebase_analytics.dart';

/// Abstract analytics interface — swap Firebase for custom backend later.
abstract class AnalyticsProvider {
  Future<void> logEvent(String name, [Map<String, Object>? params]);
  Future<void> setUserId(String id);
  Future<void> setUserProperty(String name, String value);
  Future<void> logScreenView(String screenName);
}

class FirebaseAnalyticsProvider implements AnalyticsProvider {
  final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;

  @override
  Future<void> logEvent(String name, [Map<String, Object>? params]) async {
    await _analytics.logEvent(name: name, parameters: params);
  }

  @override
  Future<void> setUserId(String id) async {
    await _analytics.setUserId(id: id);
  }

  @override
  Future<void> setUserProperty(String name, String value) async {
    await _analytics.setUserProperty(name: name, value: value);
  }

  @override
  Future<void> logScreenView(String screenName) async {
    await _analytics.logScreenView(screenName: screenName);
  }
}

/// High-level analytics service used across the app.
class AnalyticsService {
  final AnalyticsProvider _provider;

  AnalyticsService(this._provider);

  // Screen events
  Future<void> screenOpened(String name) => _provider.logScreenView(name);

  // Auth events
  Future<void> loginShown() => _provider.logEvent('login_shown');
  Future<void> loginSuccess(String method) =>
      _provider.logEvent('login_success', {'method': method});

  // Learning events
  Future<void> lessonStarted(String mode) =>
      _provider.logEvent('lesson_started', {'mode': mode});
  Future<void> lessonCompleted(String mode, int correct, int wrong) =>
      _provider.logEvent('lesson_completed', {
        'mode': mode,
        'correct': correct,
        'wrong': wrong,
      });
  Future<void> wordLearned(int wordId, String word) =>
      _provider.logEvent('word_learned', {'word_id': wordId, 'word': word});

  // Achievement events
  Future<void> achievementReached(String name) =>
      _provider.logEvent('achievement_reached', {'name': name});

  // Engagement events
  Future<void> streakUpdated(int count) =>
      _provider.logEvent('streak_updated', {'count': count});
  Future<void> dailyWordViewed(String word) =>
      _provider.logEvent('daily_word_viewed', {'word': word});

  // Button events
  Future<void> buttonClicked(String button) =>
      _provider.logEvent('button_clicked', {'button': button});

  // Cross-promo events
  Future<void> crosspromoShown(String appId) =>
      _provider.logEvent('crosspromo_shown', {'app_id': appId});
  Future<void> crosspromoClicked(String appId) =>
      _provider.logEvent('crosspromo_clicked', {'app_id': appId});

  // User properties
  Future<void> setLanguage(String lang) =>
      _provider.setUserProperty('learning_language', lang);
  Future<void> setWordsLearned(int count) =>
      _provider.setUserProperty('words_learned', count.toString());
}
