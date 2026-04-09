import 'package:flutter/material.dart';
import '../data/words_data.dart';
import '../l10n/app_localizations.dart';
import '../services/progress_service.dart';
import '../services/streak_service.dart';
import '../services/achievement_service.dart';
import 'home_screen.dart';

class LanguageSelectionScreen extends StatelessWidget {
  final ProgressService progressService;
  final StreakService? streakService;
  final AchievementService? achievementService;

  const LanguageSelectionScreen({
    super.key,
    required this.progressService,
    this.streakService,
    this.achievementService,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              Icon(
                Icons.nest_cam_wired_stand,
                size: 64,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text(
                'WordNest',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                AppLocalizations.of('en').chooseLanguage,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
              ),
              const SizedBox(height: 32),
              Expanded(
                child: ListView.builder(
                  itemCount: supportedLanguages.length,
                  itemBuilder: (context, index) {
                    final lang = supportedLanguages[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      child: ListTile(
                        leading: Text(
                          lang.flag,
                          style: const TextStyle(fontSize: 28),
                        ),
                        title: Text(
                          lang.nativeName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        subtitle: Text(lang.name),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () async {
                          await progressService.setSelectedLanguage(lang.code);
                          if (context.mounted) {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (_) => HomeScreen(
                                  progressService: progressService,
                                  streakService: streakService!,
                                  achievementService: achievementService!,
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
