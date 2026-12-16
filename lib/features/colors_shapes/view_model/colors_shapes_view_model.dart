import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import '../../../core/constants/learning_content_data.dart';
import '../../../data/models/color_shape_item.dart';
import '../../../data/services/audio_service.dart';
import '../../rewards/view_model/progress_view_model.dart';

class ColorsShapesViewModel extends ChangeNotifier {
  final JungleAudioService _audio;
  final ProgressViewModel _progressVm;
  final math.Random _rng = math.Random();

  bool _disposed = false;
  bool _celebrate = false;
  Timer? _confettiTimer;
  Timer? _nextStepTimer;
  final Set<ShapeKind> _matchedShapes = {};
  int _quizColorIdx = 0;
  List<int> _quizOptions = [];

  ColorsShapesViewModel(this._audio, this._progressVm) {
    _nextQuiz();
  }

  @override
  void dispose() {
    _disposed = true;
    _confettiTimer?.cancel();
    _nextStepTimer?.cancel();
    _audio.clearScreenAudio();
    super.dispose();
  }

  void _safeNotify() {
    if (!_disposed) notifyListeners();
  }

  List<ColorLearningItem> get colors => LearningContentData.colorsList;
  List<ShapeLearningItem> get shapes => LearningContentData.shapesList;
  bool get celebrate => _celebrate;
  Set<ShapeKind> get matchedShapes => _matchedShapes;
  ColorLearningItem get quizTarget => colors[_quizColorIdx];
  int get quizColorIdx => _quizColorIdx;
  List<int> get quizOptions => _quizOptions;

  Future<void> onColorTap(ColorLearningItem item) async {
    _audio.speak(
        '${item.name}! ${item.exampleObject} is ${item.name}. ${item.funDescription}');
    await _progressVm.completeLesson(
      categoryId: 'colors',
      earnedStars: 1,
      zoneId: 'color_waterfall',
      zoneLevel: 1,
    );
  }

  Future<void> onShapeTap(ShapeLearningItem item) async {
    _audio.speak(
        '${item.name}! Like a ${item.realWorldObject}. ${item.description}');
    await _progressVm.completeLesson(
      categoryId: 'shapes',
      earnedStars: 1,
      zoneId: 'shape_valley',
      zoneLevel: 1,
    );
  }

  Future<void> onShapeDrop(ShapeKind dropped, ShapeLearningItem target) async {
    if (dropped == target.kind) {
      _audio.playCorrect();
      _audio.speak('Great match! ${target.name}!');
      _matchedShapes.add(target.kind);
      _safeNotify();
      if (_matchedShapes.length == 4) {
        _triggerConfetti();
        await _progressVm.completeLesson(
          categoryId: 'shapes',
          earnedStars: 4,
          zoneId: 'shape_valley',
          zoneLevel: 2,
        );
        if (_disposed) return;
        _nextStepTimer?.cancel();
        _nextStepTimer = Timer(const Duration(milliseconds: 1100), () {
          if (_disposed) return;
          _matchedShapes.clear();
          _safeNotify();
        });
      }
    } else {
      _audio.playWrong();
    }
  }

  Future<void> answerColorQuiz(int idx) async {
    final c = colors[idx];
    if (idx == _quizColorIdx) {
      _audio.playCorrect();
      _audio.speak('Yes! That is ${c.name}!');
      _triggerConfetti();
      await _progressVm.completeLesson(
        categoryId: 'colors',
        earnedStars: 3,
        zoneId: 'color_waterfall',
        zoneLevel: 3,
      );
      if (_disposed) return;
      _nextStepTimer?.cancel();
      _nextStepTimer = Timer(const Duration(milliseconds: 900), () {
        if (_disposed) return;
        _nextQuiz();
        _safeNotify();
      });
    } else {
      _audio.playWrong();
    }
  }

  void _triggerConfetti() {
    _celebrate = true;
    _safeNotify();
    _confettiTimer?.cancel();
    _confettiTimer = Timer(const Duration(milliseconds: 1600), () {
      _celebrate = false;
      _safeNotify();
    });
  }

  void _nextQuiz() {
    _quizColorIdx = _rng.nextInt(colors.length);
    final set = <int>{_quizColorIdx};
    while (set.length < 3) {
      set.add(_rng.nextInt(colors.length));
    }
    _quizOptions = set.toList()..shuffle(_rng);
  }
}
