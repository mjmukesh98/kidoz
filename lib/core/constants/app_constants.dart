import 'app_strings.dart';

class AppConstants {
  AppConstants._();

  static const String appName = AppStrings.appName;
  static const String appSubtitle = AppStrings.appSubtitle;
  static const String appVersion = AppStrings.appVersion;

  // Storage Keys
  static const String keyProfile = 'jj_child_profile_v1';
  static const String keyLegacyProfiles = 'jj_child_profiles_v1';
  static const String keyOnboardingDone = 'jj_onboarding_done_v1';
  static const String keyProgressMap = 'jj_progress_map_v1';
  static const String keySettings = 'jj_settings_v1';

  // Single profile fixed ID
  static const String defaultProfileId = 'explorer_default';

  // Daily goal target in lessons/activities
  static const int defaultDailyGoal = 5;

  // Avatar species options
  static const List<String> avatarIds = [
    'lion',
    'monkey',
    'elephant',
    'parrot',
    'frog',
    'giraffe',
  ];

  static const List<String> ageGroups = AppStrings.ageGroups;
  static const List<String> supportedLanguages = AppStrings.supportedLanguages;
}
