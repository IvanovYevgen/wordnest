import 'package:firebase_remote_config/firebase_remote_config.dart';

/// Remote config service — feature flags, update policies, AB tests.
class RemoteConfigService {
  final FirebaseRemoteConfig _config = FirebaseRemoteConfig.instance;
  bool _initialized = false;

  Future<void> initialize() async {
    if (_initialized) return;

    await _config.setConfigSettings(RemoteConfigSettings(
      fetchTimeout: const Duration(minutes: 1),
      minimumFetchInterval: const Duration(hours: 1),
    ));

    await _config.setDefaults({
      'min_supported_version': '1.0.0',
      'recommended_version': '1.0.0',
      'force_update_enabled': true,
      'daily_word_enabled': true,
      'streak_enabled': true,
      'achievements_enabled': true,
      'crosspromo_enabled': false,
      'crosspromo_apps': '[]',
      'maintenance_mode': false,
      'maintenance_message': '',
    });

    try {
      await _config.fetchAndActivate();
    } catch (_) {
      // Use defaults on failure
    }

    _initialized = true;
  }

  // Update control
  String get minSupportedVersion => _config.getString('min_supported_version');
  String get recommendedVersion => _config.getString('recommended_version');
  bool get forceUpdateEnabled => _config.getBool('force_update_enabled');

  // Feature flags
  bool get dailyWordEnabled => _config.getBool('daily_word_enabled');
  bool get streakEnabled => _config.getBool('streak_enabled');
  bool get achievementsEnabled => _config.getBool('achievements_enabled');
  bool get crosspromoEnabled => _config.getBool('crosspromo_enabled');
  String get crosspromoApps => _config.getString('crosspromo_apps');

  // Maintenance
  bool get maintenanceMode => _config.getBool('maintenance_mode');
  String get maintenanceMessage => _config.getString('maintenance_message');

  /// Check if current version needs update.
  UpdateStatus checkUpdate(String currentVersion) {
    if (!forceUpdateEnabled) return UpdateStatus.upToDate;

    final current = _parseVersion(currentVersion);
    final min = _parseVersion(minSupportedVersion);
    final recommended = _parseVersion(recommendedVersion);

    if (_isOlder(current, min)) return UpdateStatus.forceUpdate;
    if (_isOlder(current, recommended)) return UpdateStatus.softUpdate;
    return UpdateStatus.upToDate;
  }

  List<int> _parseVersion(String v) {
    return v.split('.').map((s) => int.tryParse(s) ?? 0).toList();
  }

  bool _isOlder(List<int> a, List<int> b) {
    for (int i = 0; i < 3; i++) {
      final av = i < a.length ? a[i] : 0;
      final bv = i < b.length ? b[i] : 0;
      if (av < bv) return true;
      if (av > bv) return false;
    }
    return false;
  }
}

enum UpdateStatus { upToDate, softUpdate, forceUpdate }
