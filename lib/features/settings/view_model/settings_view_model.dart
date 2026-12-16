import 'package:flutter/foundation.dart';
import '../../../core/constants/app_strings.dart';
import '../../../data/models/app_settings.dart';
import '../../../data/repositories/settings_repository.dart';
import '../../../data/services/audio_service.dart';

class SettingsViewModel extends ChangeNotifier {
  final SettingsRepository _repo;
  final JungleAudioService _audio;

  late AppSettings _settings;

  SettingsViewModel(this._repo, this._audio) {
    final loaded = _repo.loadSettings();
    final normalizedLang = loaded.language.contains('Hindi')
        ? AppStrings.supportedLanguages[1]
        : AppStrings.supportedLanguages[0];
    _settings = loaded.language == normalizedLang
        ? loaded
        : loaded.copyWith(language: normalizedLang);
  }

  AppSettings get settings => _settings;
  bool get isHindiMode => _settings.language.contains('Hindi');

  Future<void> initAudio() => _audio.init(_settings);

  Future<void> update(AppSettings next) async {
    _settings = next;
    notifyListeners();
    await _repo.saveSettings(next);
    await _audio.updateSettings(next);
  }

  Future<void> toggleSound(bool v) =>
      update(_settings.copyWith(soundEffectsEnabled: v));

  Future<void> toggleMusic(bool v) =>
      update(_settings.copyWith(backgroundMusicEnabled: v));

  Future<void> toggleVoice(bool v) =>
      update(_settings.copyWith(voiceGuidanceEnabled: v));

  Future<void> toggleNotifications(bool v) =>
      update(_settings.copyWith(notificationsEnabled: v));

  Future<void> setLanguage(String lang) async {
    final normalized = lang.contains('Hindi')
        ? AppStrings.supportedLanguages[1]
        : AppStrings.supportedLanguages[0];
    await update(_settings.copyWith(language: normalized));
    if (normalized.contains('Hindi')) {
      await _audio.speakHindi(AppStrings.hindiVoiceEnabledSpeech);
    } else {
      await _audio.speak(
        AppStrings.englishVoiceEnabledSpeech,
        languageCode: 'en-US',
      );
    }
  }

  Future<void> toggleHindiQuick() async {
    final nextIsHindi = !isHindiMode;
    final nextLang = nextIsHindi
        ? AppStrings.supportedLanguages[1]
        : AppStrings.supportedLanguages[0];
    await update(_settings.copyWith(
      language: nextLang,
      voiceGuidanceEnabled: true,
    ));
    _audio.playClick();
    if (nextIsHindi) {
      await _audio.speakHindi(AppStrings.hindiVoiceEnabledSpeech);
    } else {
      await _audio.speak(
        AppStrings.englishVoiceEnabledSpeech,
        languageCode: 'en-US',
      );
    }
  }

  Future<void> setScreenTimeLimit(int mins) =>
      update(_settings.copyWith(dailyScreenTimeLimitMinutes: mins));
}
