import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../../../core/constants/learning_content_data.dart';
import '../../../data/models/number_item.dart';
import '../../../data/services/audio_service.dart';
import '../../rewards/view_model/progress_view_model.dart';

class NumbersViewModel extends ChangeNotifier {
  final JungleAudioService _audio;
  final ProgressViewModel _progressVm;
  final Random _rng = Random();

  bool _disposed = false;
  int _selectedNumber = 1;
  int _rangeIndex = 0;
  bool _celebrate = false;
  Timer? _confettiTimer;
  Timer? _nextStepTimer;

  int _traceDigit = 1;
  final List<List<Offset>> _strokes = [];
  List<Offset> _currentStroke = [];

  int _a = 2;
  int _b = 3;
  bool _isAddition = true;
  List<int> _mathChoices = [];
  int? _pickedMath;

  int _countTarget = 4;
  String _countEmoji = '🍌';
  List<int> _countChoices = [];
  int? _pickedCount;

  NumbersViewModel(this._audio, this._progressVm) {
    _nextMathQuestion();
    _nextCountQuestion();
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

  static const ranges = [
    (1, 20, '1–20'),
    (21, 50, '21–50'),
    (51, 100, '51–100'),
  ];

  int get selectedNumber => _selectedNumber;
  int get rangeIndex => _rangeIndex;
  NumberItem get currentItem =>
      LearningContentData.getNumberItem(_selectedNumber);
  bool get celebrate => _celebrate;
  int get traceDigit => _traceDigit;
  List<List<Offset>> get strokes => _strokes;
  int get a => _a;
  int get b => _b;
  bool get isAddition => _isAddition;
  int get mathAnswer => _isAddition ? _a + _b : _a - _b;
  List<int> get mathChoices => _mathChoices;
  int? get pickedMath => _pickedMath;
  int get countTarget => _countTarget;
  String get countEmoji => _countEmoji;
  List<int> get countChoices => _countChoices;
  int? get pickedCount => _pickedCount;

  void selectRange(int index) {
    _rangeIndex = index.clamp(0, ranges.length - 1);
    _selectedNumber = ranges[_rangeIndex].$1;
    _syncTabsToNumber(_selectedNumber);
    _safeNotify();
    _audio.speak('Number $_selectedNumber');
  }

  void selectNumber(int n) {
    _audio.playClick();
    _selectedNumber = n.clamp(1, 100);
    _syncTabsToNumber(_selectedNumber);
    _safeNotify();
    _audio.speak('$_selectedNumber');
  }

  void prevNumber() {
    if (_selectedNumber <= 1) return;
    _audio.playClick();
    _selectedNumber--;
    _rangeIndex = _selectedNumber <= 20 ? 0 : (_selectedNumber <= 50 ? 1 : 2);
    _syncTabsToNumber(_selectedNumber);
    _safeNotify();
    _audio.speak('$_selectedNumber');
  }

  void nextNumber() {
    if (_selectedNumber >= 100) return;
    _audio.playClick();
    _selectedNumber++;
    _rangeIndex = _selectedNumber <= 20 ? 0 : (_selectedNumber <= 50 ? 1 : 2);
    _syncTabsToNumber(_selectedNumber);
    _safeNotify();
    _audio.speak('$_selectedNumber');
  }

  void _syncTabsToNumber(int n) {
    _traceDigit = n <= 9 ? n : (n % 10);
    _strokes.clear();
    if (n >= 1 && n <= 10) {
      _nextCountQuestion(target: n);
    }
  }

  void speakCurrentNumber() {
    final item = currentItem;
    _audio.speak('${item.value}, ${item.word}! ${item.rhymeTip}');
  }

  void speakHindiNumber() {
    final (_, hindiWord, _) = LearningContentData.numberToHindi(_selectedNumber);
    _audio.speakHindi(hindiWord);
  }

  Future<void> markNumberLearned() async {
    _audio.playStar();
    _triggerConfetti();
    await _progressVm.completeLesson(
      categoryId: 'numbers',
      earnedStars: 2,
      completedNumber: _selectedNumber,
      zoneId: 'number_mountain',
      zoneLevel: 1,
    );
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

  double get traceCompletionRatio => (traceDistance / 200.0).clamp(0.0, 1.0);

  bool get isTraceReady => traceDistance >= 70.0;

  String traceSuggestion({bool isHindi = false}) {
    if (_strokes.isEmpty) {
      return LearningContentData.numberTraceGuide(_traceDigit, isHindi: isHindi);
    }
    if (traceDistance < 70.0) {
      return isHindi
          ? '💡 जारी रखें! "$_traceDigit" को थोड़ा और पूरा ट्रेस करें!'
          : '💡 Keep going! Trace more of "$_traceDigit" slowly!';
    }
    if (traceDistance < 180.0) {
      return isHindi
          ? '🌟 बहुत अच्छा! "$_traceDigit" को पूरा करें!'
          : '🌟 Nice start! Finish tracing "$_traceDigit"!';
    }
    return isHindi
        ? '✅ शानदार! सितारे पाने के लिए हरे बटन पर टैप करें! ⭐'
        : '✅ Awesome tracing! Tap the green button for stars! ⭐';
  }

  void selectTraceDigit(int digit) {
    _traceDigit = digit.clamp(0, 9);
    _strokes.clear();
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

  Future<bool> completeTracing({bool isHindi = false}) async {
    if (_strokes.isEmpty) return false;
    if (!isTraceReady) {
      _audio.playWrong();
      _audio.speak(
        isHindi
            ? 'पूरा करने से पहले थोड़ा और ट्रेस करें!'
            : 'Try tracing a little more of $_traceDigit first!',
        languageCode: isHindi ? 'hi-IN' : 'en-US',
      );
      return false;
    }
    _audio.playCorrect();
    _audio.speak('Great tracing of number $_traceDigit!');
    _triggerConfetti();
    await _progressVm.completeLesson(
      categoryId: 'numbers',
      earnedStars: 3,
      completedNumber: _traceDigit,
      zoneId: 'number_mountain',
      zoneLevel: 2,
    );
    if (_disposed) return true;
    _strokes.clear();
    _safeNotify();
    return true;
  }

  Future<void> answerMath(int choice) async {
    _pickedMath = choice;
    _safeNotify();
    if (choice == mathAnswer) {
      _audio.playCorrect();
      _audio.speak(
          'Woohoo! $_a ${_isAddition ? 'plus' : 'minus'} $_b equals $mathAnswer!');
      _triggerConfetti();
      await _progressVm.completeLesson(
        categoryId: 'numbers',
        earnedStars: 3,
        zoneId: 'number_mountain',
        zoneLevel: 3,
      );
      if (_disposed) return;
      _nextStepTimer?.cancel();
      _nextStepTimer = Timer(const Duration(milliseconds: 900), () {
        if (_disposed) return;
        _nextMathQuestion();
        _safeNotify();
      });
    } else {
      _audio.playWrong();
    }
  }

  Future<void> answerCounting(int choice) async {
    _pickedCount = choice;
    _safeNotify();
    if (choice == _countTarget) {
      _audio.playCorrect();
      _audio.speak('Yes! There are $_countTarget!');
      _triggerConfetti();
      await _progressVm.completeLesson(
        categoryId: 'numbers',
        earnedStars: 3,
        completedNumber: _countTarget,
      );
      if (_disposed) return;
      _nextStepTimer?.cancel();
      _nextStepTimer = Timer(const Duration(milliseconds: 850), () {
        if (_disposed) return;
        _nextCountQuestion();
        _safeNotify();
      });
    } else {
      _audio.playWrong();
      _audio.speak('Count again! Not $choice.');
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

  void _nextMathQuestion() {
    _isAddition = _rng.nextBool();
    if (_isAddition) {
      _a = 1 + _rng.nextInt(5);
      _b = 1 + _rng.nextInt(5);
    } else {
      _a = 3 + _rng.nextInt(6);
      _b = 1 + _rng.nextInt(_a - 1);
    }
    final ans = mathAnswer;
    final set = <int>{ans};
    while (set.length < 3) {
      set.add((ans + _rng.nextInt(5) - 2).clamp(1, 15));
    }
    _mathChoices = set.toList()..shuffle(_rng);
    _pickedMath = null;
  }

  void _nextCountQuestion({int? target}) {
    const emojis = ['🍎', '🍌', '🦋', '⭐', '🍓', '🐸'];
    _countTarget = target?.clamp(1, 10) ?? (2 + _rng.nextInt(8));
    _countEmoji = emojis[_rng.nextInt(emojis.length)];
    final set = <int>{_countTarget};
    while (set.length < 3) {
      set.add(1 + _rng.nextInt(10));
    }
    _countChoices = set.toList()..shuffle(_rng);
    _pickedCount = null;
  }
}
