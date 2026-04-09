import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'common/app_theme.dart';
import 'services/progress_service.dart';
import 'services/streak_service.dart';
import 'services/achievement_service.dart';
import 'services/analytics_service.dart';
import 'services/remote_config_service.dart';
import 'services/sync_service.dart';
import 'services/notification_service.dart';
import 'screens/home_screen.dart';
import 'screens/language_selection_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/onboarding_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  final prefs = await SharedPreferences.getInstance();
  final progressService = ProgressService(prefs);
  final streakService = StreakService(prefs);
  final achievementService = AchievementService(prefs);
  final analyticsService = AnalyticsService(FirebaseAnalyticsProvider());
  final remoteConfigService = RemoteConfigService();
  final syncService = SyncService(prefs);
  final notificationService = NotificationService();

  // Initialize async services (non-blocking)
  try { await remoteConfigService.initialize(); } catch (_) {}
  try { await notificationService.initialize(); } catch (_) {}
  try { await notificationService.requestPermissions(); } catch (_) {}

  // Schedule daily reminder at 10:00
  try {
    await notificationService.scheduleDailyReminder(
      hour: 10, minute: 0,
      title: '📚 Time to learn!',
      body: 'Your daily word is waiting. Keep your streak alive!',
    );
  } catch (_) {}

  runApp(WordNestApp(
    progressService: progressService,
    streakService: streakService,
    achievementService: achievementService,
    analyticsService: analyticsService,
    remoteConfigService: remoteConfigService,
    syncService: syncService,
    notificationService: notificationService,
  ));
}

class WordNestApp extends StatelessWidget {
  final ProgressService progressService;
  final StreakService streakService;
  final AchievementService achievementService;
  final AnalyticsService analyticsService;
  final RemoteConfigService remoteConfigService;
  final SyncService syncService;
  final NotificationService notificationService;

  const WordNestApp({
    super.key,
    required this.progressService,
    required this.streakService,
    required this.achievementService,
    required this.analyticsService,
    required this.remoteConfigService,
    required this.syncService,
    required this.notificationService,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WordNest',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          if (snapshot.data == null) {
            analyticsService.loginShown();
            return const AuthScreen();
          }

          // Set analytics context (non-blocking)
          try { analyticsService.setLanguage(progressService.selectedLanguage); } catch (_) {}

          // Sync progress on login (non-blocking, fire-and-forget)
          _syncOnLogin();

          // Check forced update
          return ForceUpdateGate(
            remoteConfigService: remoteConfigService,
            currentVersion: '1.0.0',
            child: _buildMainContent(),
          );
        },
      ),
    );
  }

  Future<void> _syncOnLogin() async {
    if (syncService.canSync) {
      try {
        final local = progressService.loadProgress();
        final merged = await syncService.syncProgress(local);
        await progressService.saveProgress(merged);
        await syncService.saveUserProfile();
      } catch (_) {
        // Sync failed silently — local data still works
      }
    }
  }

  Widget _buildMainContent() {
    return _OnboardingGate(
      onComplete: () {},
      child: Builder(
        builder: (context) {
          final hasChosenLanguage = progressService.hasChosenLanguage;
          return hasChosenLanguage
              ? HomeScreen(
                  progressService: progressService,
                  streakService: streakService,
                  achievementService: achievementService,
                  analyticsService: analyticsService,
                )
              : LanguageSelectionScreen(
                  progressService: progressService,
                  streakService: streakService,
                  achievementService: achievementService,
                );
        },
      ),
    );
  }
}

/// Checks Remote Config for forced/soft update requirement.
class ForceUpdateGate extends StatelessWidget {
  final RemoteConfigService remoteConfigService;
  final String currentVersion;
  final Widget child;

  const ForceUpdateGate({
    super.key,
    required this.remoteConfigService,
    required this.currentVersion,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final status = remoteConfigService.checkUpdate(currentVersion);

    if (status == UpdateStatus.forceUpdate) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.system_update, size: 80, color: Colors.orange),
                const SizedBox(height: 24),
                Text(
                  'Update Required',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Text(
                  'A new version of WordNest is available. Please update to continue.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.grey[600]),
                ),
                const SizedBox(height: 32),
                FilledButton(
                  onPressed: () {
                    // TODO: open app store URL
                  },
                  child: const Text('Update Now'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    if (status == UpdateStatus.softUpdate) {
      // Show soft update banner but allow usage
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          ScaffoldMessenger.maybeOf(context)?.showSnackBar(
            const SnackBar(
              content: Text('A new version is available. Update for the best experience!'),
              duration: Duration(seconds: 5),
            ),
          );
        }
      });
    }

    return child;
  }
}

/// Shows onboarding on first launch, then the main content.
class _OnboardingGate extends StatefulWidget {
  final Widget child;
  final VoidCallback onComplete;

  const _OnboardingGate({required this.child, required this.onComplete});

  @override
  State<_OnboardingGate> createState() => _OnboardingGateState();
}

class _OnboardingGateState extends State<_OnboardingGate> {
  bool? _seen;

  @override
  void initState() {
    super.initState();
    _checkOnboarding();
  }

  Future<void> _checkOnboarding() async {
    final seen = await OnboardingScreen.hasSeenOnboarding();
    setState(() => _seen = seen);
  }

  @override
  Widget build(BuildContext context) {
    if (_seen == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_seen == false) {
      return OnboardingScreen(
        onComplete: () {
          setState(() => _seen = true);
          widget.onComplete();
        },
      );
    }
    return widget.child;
  }
}
