import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../../core/constants/app_strings.dart';
import '../../../data/services/audio_service.dart';
import 'progress_view_model.dart';

class RewardsViewModel extends ChangeNotifier {
  final JungleAudioService _audio;
  final ProgressViewModel _progressVm;

  bool _disposed = false;
  bool _chestOpen = false;
  bool _celebrate = false;
  Timer? _chestTimer;
  Timer? _confettiTimer;

  RewardsViewModel(this._audio, this._progressVm);

  @override
  void dispose() {
    _disposed = true;
    _chestTimer?.cancel();
    _confettiTimer?.cancel();
    _audio.clearScreenAudio();
    super.dispose();
  }

  void _safeNotify() {
    if (!_disposed) notifyListeners();
  }

  bool get chestOpen => _chestOpen;
  bool get celebrate => _celebrate;

  Future<void> openChest() async {
    _audio.playAchievement();
    _chestOpen = true;
    _triggerConfetti();
    await _progressVm.openTreasureChest();
    if (_disposed) return;
    _audio.speak(AppStrings.chestOpenedSpeech);
    _chestTimer?.cancel();
    _chestTimer = Timer(const Duration(seconds: 2), () {
      _chestOpen = false;
      _safeNotify();
    });
  }

  Future<void> claimDailyReward() async {
    _audio.playAchievement();
    _triggerConfetti();
    await _progressVm.claimDailyReward();
  }

  void speakCompanionQuote(String name, String quote) {
    _audio.speak('$name: $quote');
  }

  void playLockedFeedback() {
    _audio.playWrong();
  }

  void _triggerConfetti() {
    _celebrate = true;
    _safeNotify();
    _confettiTimer?.cancel();
    _confettiTimer = Timer(const Duration(milliseconds: 1700), () {
      _celebrate = false;
      _safeNotify();
    });
  }
}
