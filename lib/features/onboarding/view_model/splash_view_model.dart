import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../../data/services/audio_service.dart';
import '../../settings/view_model/settings_view_model.dart';

class SplashViewModel extends ChangeNotifier {
  double _loadProgress = 0.0;
  Timer? _timer;
  bool _isCompleted = false;

  double get loadProgress => _loadProgress;
  bool get isCompleted => _isCompleted;

  void start(SettingsViewModel settingsVm, JungleAudioService audio) {
    settingsVm.initAudio();
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: 45), (t) {
      _loadProgress = (_loadProgress + 0.03).clamp(0.0, 1.0);
      if (_loadProgress >= 1.0) {
        t.cancel();
        _isCompleted = true;
      }
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
