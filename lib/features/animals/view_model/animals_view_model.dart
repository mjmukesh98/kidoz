import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';
import '../../../core/constants/learning_content_data.dart';
import '../../../data/models/animal_item.dart';
import '../../../data/services/audio_service.dart';
import '../../rewards/view_model/progress_view_model.dart';

class AnimalsViewModel extends ChangeNotifier {
  final JungleAudioService _audio;
  final ProgressViewModel _progressVm;
  final Random _rng = Random();

  bool _disposed = false;
  AnimalGroup? _selectedGroup;
  bool _quizMode = false;
  bool _celebrate = false;
  Timer? _confettiTimer;
  Timer? _nextStepTimer;

  late AnimalItem _quizTarget;
  List<AnimalItem> _quizOptions = [];

  AnimalsViewModel(this._audio, this._progressVm, {String? initialGroup}) {
    if (initialGroup != null) {
      for (final g in AnimalGroup.values) {
        if (g.name == initialGroup) {
          _selectedGroup = g;
        }
      }
    }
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

  AnimalGroup? get selectedGroup => _selectedGroup;
  bool get quizMode => _quizMode;
  bool get celebrate => _celebrate;
  AnimalItem get quizTarget => _quizTarget;
  List<AnimalItem> get quizOptions => _quizOptions;

  List<AnimalItem> get filteredAnimals {
    const all = LearningContentData.animalsList;
    return _selectedGroup == null
        ? all
        : all.where((a) => a.group == _selectedGroup).toList();
  }

  void setGroup(AnimalGroup? group) {
    _selectedGroup = group;
    _safeNotify();
  }

  void setQuizMode(bool isQuiz) {
    _quizMode = isQuiz;
    _safeNotify();
    if (isQuiz) {
      _audio.speak('Who says ${_quizTarget.soundText}?');
    }
  }

  void speakQuizPrompt() {
    _audio.speak('Who says ${_quizTarget.soundText}?');
  }

  Future<void> onAnimalTap(AnimalItem animal) async {
    _audio.speak('${animal.name}! ${animal.soundText}. ${animal.funFact}');
    await _progressVm.completeLesson(
      categoryId: 'animals',
      secondaryCategoryId: animal.group == AnimalGroup.birds ? 'birds' : null,
      earnedStars: 1,
      zoneId: 'animal_kingdom',
      zoneLevel: 1,
    );
  }

  Future<void> answerQuiz(AnimalItem opt) async {
    if (opt.id == _quizTarget.id) {
      _audio.playCorrect();
      _audio.speak('Roar-some! That is the ${opt.name}!');
      _triggerConfetti();
      await _progressVm.completeLesson(
        categoryId: 'animals',
        secondaryCategoryId: opt.group == AnimalGroup.birds ? 'birds' : null,
        earnedStars: 3,
        zoneId: 'animal_kingdom',
        zoneLevel: 2,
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
    const all = LearningContentData.animalsList;
    _quizTarget = all[_rng.nextInt(all.length)];
    final set = <AnimalItem>{_quizTarget};
    while (set.length < 3) {
      set.add(all[_rng.nextInt(all.length)]);
    }
    _quizOptions = set.toList()..shuffle(_rng);
  }
}
