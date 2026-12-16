import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';
import '../models/app_settings.dart';

class JungleAudioService {
  static final RegExp _devanagariRegex = RegExp(r'[\u0900-\u097F]');

  final bool enablePlatformPlugins;
  AudioPlayer? _sfxPlayer;
  AudioPlayer? _bgmPlayer;
  FlutterTts? _tts;

  AppSettings _settings = const AppSettings();
  bool _initialized = false;
  bool _bgmAssetLoaded = false;
  bool _bgmPlaying = false;
  bool _inBackground = false;
  String _activeLangCode = 'en-US';
  String _lastAppliedTtsCode = 'en-US';
  Map<String, String>? _preferredEnVoice;
  Map<String, String>? _preferredHiVoice;

  JungleAudioService({this.enablePlatformPlugins = true});

  AudioPlayer get _sfx => _sfxPlayer ??= AudioPlayer();
  AudioPlayer get _bgm => _bgmPlayer ??= AudioPlayer();
  FlutterTts get _voice => _tts ??= FlutterTts();

  bool get isInBackground => _inBackground;
  bool get isBgmPlaying => _bgmPlaying;

  Future<void> init(AppSettings settings) async {
    _settings = settings;
    if (_initialized || !enablePlatformPlugins) return;
    _initialized = true;
    try {
      // Bright, warm, kid-friendly storyteller pitch & steady clear cadence
      await _voice.setPitch(1.26);
      await _voice.setVolume(1.0);
      await _discoverKidFriendlyVoices();
      await _applyLanguage(settings.language);
    } catch (_) {}

    if (settings.backgroundMusicEnabled && !_inBackground) {
      await startBackgroundMusic();
    }
  }

  Future<void> _discoverKidFriendlyVoices() async {
    try {
      final rawVoices = await _voice.getVoices;
      if (rawVoices is! List) return;
      for (final v in rawVoices) {
        if (v is! Map) continue;
        final name = (v['name'] ?? '').toString();
        final locale = (v['locale'] ?? '').toString();
        if (name.isEmpty || locale.isEmpty) continue;
        final lower = name.toLowerCase();
        final lowerLoc = locale.toLowerCase();

        if (_preferredEnVoice == null &&
            lowerLoc.startsWith('en') &&
            (lower.contains('female') ||
                lower.contains('en-in-x-enc') ||
                lower.contains('en-us-x-sfg') ||
                lower.contains('natural') ||
                lower.contains('local'))) {
          _preferredEnVoice = {'name': name, 'locale': locale};
        }
        if (_preferredHiVoice == null &&
            lowerLoc.startsWith('hi') &&
            (lower.contains('female') ||
                lower.contains('hi-in-x-hia') ||
                lower.contains('hi-in-x-hic') ||
                lower.contains('natural') ||
                lower.contains('local'))) {
          _preferredHiVoice = {'name': name, 'locale': locale};
        }
      }
    } catch (_) {}
  }

  Future<void> updateSettings(AppSettings settings) async {
    final prevMusic = _settings.backgroundMusicEnabled;
    final prevLang = _settings.language;
    _settings = settings;

    if (prevLang != settings.language) {
      await _applyLanguage(settings.language);
    }
    if (prevMusic != settings.backgroundMusicEnabled) {
      if (settings.backgroundMusicEnabled && !_inBackground) {
        await startBackgroundMusic();
      } else {
        await stopBackgroundMusic();
      }
    }
    if (!settings.voiceGuidanceEnabled && enablePlatformPlugins) {
      await stopSpeaking();
    }
  }

  String _resolveLanguageCode(String language) {
    return language.contains('Hindi') ? 'hi-IN' : 'en-US';
  }

  Future<void> _applyTtsProfile(String langCode) async {
    _lastAppliedTtsCode = langCode;
    await _voice.setLanguage(langCode);
    await _voice.setPitch(langCode == 'hi-IN' ? 1.22 : 1.26);
    await _voice.setSpeechRate(langCode == 'hi-IN' ? 0.42 : 0.45);
    final preferred = langCode == 'hi-IN' ? _preferredHiVoice : _preferredEnVoice;
    if (preferred != null) {
      try {
        await _voice.setVoice(preferred);
      } catch (_) {}
    }
  }

  Future<void> _applyLanguage(String language) async {
    _activeLangCode = _resolveLanguageCode(language);
    if (!enablePlatformPlugins) return;
    try {
      await _applyTtsProfile(_activeLangCode);
    } catch (_) {}
  }

  Future<void> startBackgroundMusic() async {
    if (!enablePlatformPlugins ||
        !_settings.backgroundMusicEnabled ||
        _inBackground ||
        _bgmPlaying) {
      return;
    }
    try {
      if (!_bgmAssetLoaded) {
        await _bgm.setAsset('assets/audio/jungle_bgm.wav');
        await _bgm.setLoopMode(LoopMode.one);
        await _bgm.setVolume(0.24);
        _bgmAssetLoaded = true;
      }
      _bgmPlaying = true;
      await _bgm.play();
    } catch (_) {
      _bgmPlaying = false;
      _bgmAssetLoaded = false;
    }
  }

  Future<void> stopBackgroundMusic() async {
    _bgmPlaying = false;
    if (!enablePlatformPlugins || _bgmPlayer == null) return;
    try {
      await _bgmPlayer!.pause();
    } catch (_) {}
  }

  /// Stops all voice speech, sound effects, and pauses background music
  /// immediately when the app leaves the foreground.
  Future<void> onAppBackground() async {
    _inBackground = true;
    await stopSpeaking();
    await stopSfx();
    await stopBackgroundMusic();
  }

  /// Resumes background music when the user returns to the app,
  /// only if background music is enabled in settings.
  Future<void> onAppForeground() async {
    _inBackground = false;
    if (_initialized && _settings.backgroundMusicEnabled) {
      await startBackgroundMusic();
    }
  }

  Future<void> playClick() async {
    if (_inBackground) return;
    if (enablePlatformPlugins) HapticFeedback.lightImpact();
    await _playSfx('assets/audio/click.wav', volume: 0.5);
  }

  Future<void> playCorrect() async {
    if (_inBackground) return;
    if (enablePlatformPlugins) HapticFeedback.mediumImpact();
    await _playSfx('assets/audio/correct.wav', volume: 0.75);
  }

  Future<void> playWrong() async {
    if (_inBackground) return;
    await _playSfx('assets/audio/wrong.wav', volume: 0.55);
  }

  Future<void> playStar() async {
    if (_inBackground) return;
    await _playSfx('assets/audio/star.wav', volume: 0.75);
  }

  Future<void> playAchievement() async {
    if (_inBackground) return;
    if (enablePlatformPlugins) HapticFeedback.heavyImpact();
    await _playSfx('assets/audio/achievement.wav', volume: 0.85);
  }

  Future<void> _playSfx(String assetPath, {double volume = 0.7}) async {
    if (!enablePlatformPlugins ||
        !_settings.soundEffectsEnabled ||
        _inBackground) {
      return;
    }
    try {
      await _sfx.stop();
      await _sfx.setAsset(assetPath);
      await _sfx.setVolume(volume);
      await _sfx.play();
    } catch (_) {}
  }

  /// Speaks [text] using [languageCode] if provided, or automatically switches to
  /// `hi-IN` when Devanagari script is detected so Hindi cards always speak
  /// clearly in a cheerful Hindi voice regardless of global settings.
  Future<void> speak(String text, {String? languageCode}) async {
    if (!enablePlatformPlugins ||
        !_settings.voiceGuidanceEnabled ||
        _inBackground ||
        text.trim().isEmpty) {
      return;
    }
    try {
      await _voice.stop();
      final targetCode = languageCode ??
          (_devanagariRegex.hasMatch(text) ? 'hi-IN' : _activeLangCode);
      if (targetCode != _lastAppliedTtsCode) {
        await _applyTtsProfile(targetCode);
      }
      await _voice.speak(text);
    } catch (_) {}
  }

  /// Convenience helper to speak text explicitly in Hindi (`hi-IN`).
  Future<void> speakHindi(String text) => speak(text, languageCode: 'hi-IN');

  Future<void> stopSpeaking() async {
    if (!enablePlatformPlugins || _tts == null) return;
    try {
      await _tts!.stop();
    } catch (_) {}
  }

  Future<void> stopSfx() async {
    if (!enablePlatformPlugins || _sfxPlayer == null) return;
    try {
      await _sfxPlayer!.stop();
    } catch (_) {}
  }

  /// Clears all screen-specific speech and sound effects when leaving a screen.
  Future<void> clearScreenAudio() async {
    await stopSpeaking();
    await stopSfx();
  }

  void dispose() {
    _inBackground = true;
    _bgmPlaying = false;
    try {
      _tts?.stop();
    } catch (_) {}
    _sfxPlayer?.dispose();
    _bgmPlayer?.dispose();
  }
}
