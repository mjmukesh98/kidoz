import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../../../core/constants/learning_content_data.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/alphabet_item.dart';
import '../../../data/services/audio_service.dart';
import '../../rewards/view_model/progress_view_model.dart';

class AlphabetViewModel extends ChangeNotifier {
  final JungleAudioService _audio;
  final ProgressViewModel _progressVm;
  final Random _rng = Random();

  bool _disposed = false;
  int _selectedIndex = 0;
  bool _celebrate = false;
  Timer? _confettiTimer;
  Timer? _nextStepTimer;

  final List<List<Offset>> _strokes = [];
  List<Offset> _currentStroke = [];
  Color _traceColor = AppColors.jungleGreen;

  int _quizTargetIdx = 0;
  List<int> _quizOptions = [];
  int? _selectedQuizOpt;

  int _missingStartIdx = 0;
  int _missingOffset = 1;
  List<String> _missingChoices = [];
  String? _selectedMissingChoice;

  AlphabetViewModel(this._audio, this._progressVm) {
    _generateMatchQuiz();
    _generateMissingPuzzle();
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

  List<AlphabetItem> get items => LearningContentData.alphabetItems;
  AlphabetItem get currentItem => items[_selectedIndex];
  int get selectedIndex => _selectedIndex;
  bool get celebrate => _celebrate;
  List<List<Offset>> get strokes => _strokes;
  Color get traceColor => _traceColor;
  AlphabetItem get quizTarget => items[_quizTargetIdx];
  int get quizTargetIdx => _quizTargetIdx;
  List<int> get quizOptions => _quizOptions;
  int? get selectedQuizOpt => _selectedQuizOpt;
  int get missingStartIdx => _missingStartIdx;
  int get missingOffset => _missingOffset;
  List<String> get missingChoices => _missingChoices;
  String? get selectedMissingChoice => _selectedMissingChoice;
  String get missingAnswer => items[_missingStartIdx + _missingOffset].letter;

  void selectLetter(int index) {
    _audio.playClick();
    _selectedIndex = index.clamp(0, items.length - 1);
    _strokes.clear();
    _syncTabsToSelected();
    _safeNotify();
    speakCurrent();
  }

  void prevLetter() {
    if (_selectedIndex <= 0) return;
    _audio.playClick();
    _selectedIndex--;
    _strokes.clear();
    _syncTabsToSelected();
    _safeNotify();
    speakCurrent();
  }

  void nextLetter() {
    if (_selectedIndex >= items.length - 1) return;
    _audio.playClick();
    _selectedIndex++;
    _strokes.clear();
    _syncTabsToSelected();
    _safeNotify();
    speakCurrent();
  }

  void _syncTabsToSelected() {
    _generateMatchQuiz(preferredTargetIdx: _selectedIndex);
    _generateMissingPuzzle(preferredStartIdx: _selectedIndex);
  }

  void speakCurrent() {
    final item = currentItem;
    _audio.speak('${item.letter} for ${item.word}! ${item.funFact}');
  }

  void speakHindiWord() {
    final hint = LearningContentData.alphabetHindiHints[currentItem.letter];
    if (hint == null) return;
    _audio.speakHindi('${hint.$1}! ${currentItem.word} को हिंदी में ${hint.$1} कहते हैं।');
  }

  double get traceDistance {
    double total = 0.0;
    for (final stroke in _strokes) {
      for (int i = 1; i < stroke.length; i++) {
        total += (stroke[i] - stroke[i - 1]).distance;
      }
    }
    return total;
  }

  double get traceCompletionRatio => (traceDistance / 220.0).clamp(0.0, 1.0);

  bool get isTraceReady => traceDistance >= 75.0;

  String traceSuggestion({bool isHindi = false}) {
    final letter = currentItem.letter;
    if (_strokes.isEmpty) {
      return LearningContentData.letterTraceGuide(letter, isHindi: isHindi);
    }
    if (traceDistance < 75.0) {
      return isHindi
          ? '💡 जारी रखें! "$letter" को थोड़ा और पूरा ट्रेस करें!'
          : '💡 Keep going! Trace more of "$letter" slowly!';
    }
    if (traceDistance < 200.0) {
      return isHindi
          ? '🌟 बहुत अच्छा! "$letter" को पूरा करें!'
          : '🌟 Nice start! Finish tracing "$letter"!';
    }
    return isHindi
        ? '✅ शानदार! सितारे पाने के लिए हरे बटन पर टैप करें! ⭐'
        : '✅ Awesome tracing! Tap the green button for stars! ⭐';
  }

  void setTraceColor(Color c) {
    _traceColor = c;
    _safeNotify();
  }

  void startStroke(Offset pos) {
    _currentStroke = [pos];
    _strokes.add(_currentStroke);
    _safeNotify();
  }

  void updateStroke(Offset pos) {
    _currentStroke.add(pos);
    _safeNotify();
  }

  void clearStrokes() {
    _strokes.clear();
    _safeNotify();
  }

  Future<void> markLetterLearned(bool alreadyDone) async {
    _audio.playStar();
    _triggerConfetti();
    await _progressVm.completeLesson(
      categoryId: 'alphabet',
      earnedStars: alreadyDone ? 1 : 3,
      completedLetter: currentItem.letter,
      zoneId: 'alphabet_forest',
      zoneLevel: 1,
    );
  }

  Future<bool> completeTracing({bool isHindi = false}) async {
    if (_strokes.isEmpty) return false;
    if (!isTraceReady) {
      _audio.playWrong();
      _audio.speak(
        isHindi
            ? 'पूरा करने से पहले थोड़ा और ट्रेस करें!'
            : 'Try tracing a little more of ${currentItem.letter} first!',
        languageCode: isHindi ? 'hi-IN' : 'en-US',
      );
      return false;
    }
    _audio.playCorrect();
    _audio.speak('Great tracing of ${currentItem.letter}!');
    _triggerConfetti();
    await _progressVm.completeLesson(
      categoryId: 'alphabet',
      earnedStars: 4,
      completedLetter: currentItem.letter,
      zoneId: 'alphabet_forest',
      zoneLevel: 2,
    );
    if (_disposed) return true;
    _strokes.clear();
    _safeNotify();
    return true;
  }

  Future<void> answerMatchQuiz(int idx) async {
    _selectedQuizOpt = idx;
    _safeNotify();
    final opt = items[idx];
    if (idx == _quizTargetIdx) {
      _audio.playCorrect();
      _audio.speak('Yay! ${opt.letter} is for ${opt.word}!');
      _triggerConfetti();
      await _progressVm.completeLesson(
        categoryId: 'alphabet',
        earnedStars: 3,
        completedLetter: quizTarget.letter,
        zoneId: 'alphabet_forest',
        zoneLevel: 3,
      );
      if (_disposed) return;
      _nextStepTimer?.cancel();
      _nextStepTimer = Timer(const Duration(milliseconds: 900), () {
        if (_disposed) return;
        _generateMatchQuiz();
        _safeNotify();
      });
    } else {
      _audio.playWrong();
      _audio.speak('Almost! That is ${opt.word}. Try another!');
    }
  }

  Future<void> answerMissingPuzzle(String letter) async {
    _selectedMissingChoice = letter;
    _safeNotify();
    if (letter == missingAnswer) {
      _audio.playCorrect();
      _audio.speak('Awesome! $letter fits right there!');
      _triggerConfetti();
      await _progressVm.completeLesson(
        categoryId: 'alphabet',
        earnedStars: 3,
        completedLetter: letter,
      );
      if (_disposed) return;
      _nextStepTimer?.cancel();
      _nextStepTimer = Timer(const Duration(milliseconds: 900), () {
        if (_disposed) return;
        _generateMissingPuzzle();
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
    _confettiTimer = Timer(const Duration(milliseconds: 1700), () {
      _celebrate = false;
      _safeNotify();
    });
  }

  void _generateMatchQuiz({int? preferredTargetIdx}) {
    _quizTargetIdx = preferredTargetIdx != null
        ? preferredTargetIdx.clamp(0, items.length - 1)
        : _rng.nextInt(items.length);
    final set = <int>{_quizTargetIdx};
    while (set.length < 3) {
      set.add(_rng.nextInt(items.length));
    }
    _quizOptions = set.toList()..shuffle(_rng);
    _selectedQuizOpt = null;
  }

  void _generateMissingPuzzle({int? preferredStartIdx}) {
    final maxStart = items.length - 4;
    _missingStartIdx = preferredStartIdx != null
        ? preferredStartIdx.clamp(0, maxStart)
        : _rng.nextInt(maxStart + 1);
    _missingOffset = 1 + _rng.nextInt(2);
    final answer = items[_missingStartIdx + _missingOffset].letter;
    final choices = <String>{answer};
    while (choices.length < 3) {
      choices.add(items[_rng.nextInt(items.length)].letter);
    }
    _missingChoices = choices.toList()..shuffle(_rng);
    _selectedMissingChoice = null;
  }
}
