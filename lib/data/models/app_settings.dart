import '../../core/constants/app_strings.dart';

class AppSettings {
  final bool soundEffectsEnabled;
  final bool backgroundMusicEnabled;
  final bool voiceGuidanceEnabled;
  final bool notificationsEnabled;
  final String language;
  final int dailyScreenTimeLimitMinutes;
  final bool safeModeEnabled;

  const AppSettings({
    this.soundEffectsEnabled = true,
    this.backgroundMusicEnabled = true,
    this.voiceGuidanceEnabled = true,
    this.notificationsEnabled = true,
    this.language = 'English',
    this.dailyScreenTimeLimitMinutes = 30,
    this.safeModeEnabled = true,
  });

  AppSettings copyWith({
    bool? soundEffectsEnabled,
    bool? backgroundMusicEnabled,
    bool? voiceGuidanceEnabled,
    bool? notificationsEnabled,
    String? language,
    int? dailyScreenTimeLimitMinutes,
    bool? safeModeEnabled,
  }) {
    return AppSettings(
      soundEffectsEnabled: soundEffectsEnabled ?? this.soundEffectsEnabled,
      backgroundMusicEnabled:
          backgroundMusicEnabled ?? this.backgroundMusicEnabled,
      voiceGuidanceEnabled: voiceGuidanceEnabled ?? this.voiceGuidanceEnabled,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      language: language ?? this.language,
      dailyScreenTimeLimitMinutes:
          dailyScreenTimeLimitMinutes ?? this.dailyScreenTimeLimitMinutes,
      safeModeEnabled: safeModeEnabled ?? this.safeModeEnabled,
    );
  }

  Map<String, dynamic> toJson() => {
        'soundEffectsEnabled': soundEffectsEnabled,
        'backgroundMusicEnabled': backgroundMusicEnabled,
        'voiceGuidanceEnabled': voiceGuidanceEnabled,
        'notificationsEnabled': notificationsEnabled,
        'language': language,
        'dailyScreenTimeLimitMinutes': dailyScreenTimeLimitMinutes,
        'safeModeEnabled': safeModeEnabled,
      };

  factory AppSettings.fromJson(Map<String, dynamic> json) => AppSettings(
        soundEffectsEnabled: json['soundEffectsEnabled'] as bool? ?? true,
        backgroundMusicEnabled:
            json['backgroundMusicEnabled'] as bool? ?? true,
        voiceGuidanceEnabled: json['voiceGuidanceEnabled'] as bool? ?? true,
        notificationsEnabled: json['notificationsEnabled'] as bool? ?? true,
        language:
            json['language'] as String? ?? AppStrings.supportedLanguages.first,
        dailyScreenTimeLimitMinutes:
            json['dailyScreenTimeLimitMinutes'] as int? ?? 30,
        safeModeEnabled: json['safeModeEnabled'] as bool? ?? true,
      );
}
