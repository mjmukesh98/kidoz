import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';
import '../../../core/constants/learning_content_data.dart';
import '../../../data/models/hindi_item.dart';
import '../../../data/services/audio_service.dart';
import '../../rewards/view_model/progress_view_model.dart';

class HindiViewModel extends ChangeNotifier {
  final JungleAudioService _audio;
  final ProgressViewModel _progressVm;
  final Random _rng = Random();

  bool _disposed = false;
  HindiGroup _selectedGroup = HindiGroup.swar;
  int _selectedIndex = 0;
  bool _quizMode = false;
  bool _celebrate = false;
  Timer? _confettiTimer;
  Timer? _nextStepTimer;
  final Set<String> _learnedSymbols = {};

  late HindiItem _quizTarget;
  List<HindiItem> _quizOptions = [];
  String? _selectedQuizSymbol;

  HindiViewModel(this._audio, this._progressVm) {
    _generateQuiz();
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

  HindiGroup get selectedGroup => _selectedGroup;
  List<HindiItem> get groupItems => LearningContentData.hindiItems
      .where((e) => e.group == _selectedGroup)
      .toList();
  int get selectedIndex => _selectedIndex.clamp(0, groupItems.length - 1);
  HindiItem get currentItem => groupItems[selectedIndex];
  bool get quizMode => _quizMode;
  bool get celebrate => _celebrate;
  bool isSymbolLearned(String symbol) =>
      _learnedSymbols.contains(symbol) ||
      _progressVm.progress.completedHindiSymbols.contains(symbol);

  HindiItem get quizTarget => _quizTarget;
  List<HindiItem> get quizOptions => _quizOptions;
  String? get selectedQuizSymbol => _selectedQuizSymbol;

  void selectGroup(HindiGroup group) {
    _audio.playClick();
    _selectedGroup = group;
    _selectedIndex = 0;
    _generateQuiz(preferredTarget: currentItem);
    _safeNotify();
    if (_quizMode) {
      speakQuizPrompt();
    } else {
      speakCurrent();
    }
  }

  void selectIndex(int index) {
    _audio.playClick();
    _selectedIndex = index.clamp(0, groupItems.length - 1);
    _generateQuiz(preferredTarget: currentItem);
    _safeNotify();
    speakCurrent();
  }

  void prevItem() {
    if (_selectedIndex <= 0) return;
    _audio.playClick();
    _selectedIndex--;
    _generateQuiz(preferredTarget: currentItem);
    _safeNotify();
    speakCurrent();
  }

  void nextItem() {
    if (_selectedIndex >= groupItems.length - 1) return;
    _audio.playClick();
    _selectedIndex++;
    _generateQuiz(preferredTarget: currentItem);
    _safeNotify();
    speakCurrent();
  }

  void setQuizMode(bool isQuiz) {
    _audio.playClick();
    _quizMode = isQuiz;
    if (isQuiz) {
      _generateQuiz(preferredTarget: currentItem);
      speakQuizPrompt();
    }
    _safeNotify();
  }

  void speakCurrent() {
    _audio.speakHindi(currentItem.spokenHindi);
  }

  void speakWordOnly() {
    _audio.speakHindi('${currentItem.symbol}, ${currentItem.word}');
  }

  void speakQuizPrompt() {
    _audio.speakHindi('${_quizTarget.word} चुनें! ${_quizTarget.spokenHindi}');
  }

  Future<void> markLearned() async {
    final alreadyDone = isSymbolLearned(currentItem.symbol);
    _learnedSymbols.add(currentItem.symbol);
    _audio.playStar();
    _audio.speakHindi('शाबाश! ${currentItem.word} सीख लिया!');
    _triggerConfetti();
    await _progressVm.completeLesson(
      categoryId: 'hindi',
      earnedStars: alreadyDone ? 1 : 3,
      completedHindiSymbol: currentItem.symbol,
    );
    _safeNotify();
  }

  Future<void> answerQuiz(HindiItem picked) async {
    _selectedQuizSymbol = picked.symbol;
    _safeNotify();

    if (picked.symbol == _quizTarget.symbol) {
      _learnedSymbols.add(picked.symbol);
      _audio.playCorrect();
      _audio.speakHindi('शाबाश! ${picked.word} बिल्कुल सही है!');
      _triggerConfetti();
      await _progressVm.completeLesson(
        categoryId: 'hindi',
        earnedStars: 3,
        completedHindiSymbol: picked.symbol,
      );
      if (_disposed) return;
      _nextStepTimer?.cancel();
      _nextStepTimer = Timer(const Duration(milliseconds: 950), () {
        if (_disposed) return;
        _generateQuiz();
        speakQuizPrompt();
        _safeNotify();
      });
    } else {
      _audio.playWrong();
      _audio.speakHindi('यह ${picked.word} है! फिर से सुनें।');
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

  void _generateQuiz({HindiItem? preferredTarget}) {
    final pool = groupItems.length >= 3
        ? groupItems
        : LearningContentData.hindiItems;
    _quizTarget = (preferredTarget != null && pool.contains(preferredTarget))
        ? preferredTarget
        : pool[_rng.nextInt(pool.length)];
    final opts = <HindiItem>{_quizTarget};
    while (opts.length < 3) {
      opts.add(pool[_rng.nextInt(pool.length)]);
    }
    _quizOptions = opts.toList()..shuffle(_rng);
    _selectedQuizSymbol = null;
  }
}
