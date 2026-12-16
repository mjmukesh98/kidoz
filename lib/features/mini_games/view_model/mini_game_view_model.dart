import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/constants/learning_content_data.dart';
import '../../../data/services/audio_service.dart';
import '../../rewards/view_model/progress_view_model.dart';
import '../mini_games_hub_screen.dart';

class ChoiceOption {
  final String label;
  final String emoji;
  final Color? color;
  final bool isCorrect;

  ChoiceOption({
    required this.label,
    required this.emoji,
    this.color,
    this.isCorrect = false,
  });
}

class PuzzlePiece {
  final int id;
  final String emoji;
  final String label;

  PuzzlePiece({required this.id, required this.emoji, required this.label});
}

class MiniGameViewModel extends ChangeNotifier {
  final JungleAudioService _audio;
  final ProgressViewModel _progressVm;
  final String gameId;
  final Random _rng = Random();

  static const int totalRounds = 5;

  bool _disposed = false;
  int _level = 1;
  int _round = 1;
  int _score = 0;
  bool _levelComplete = false;
  bool _celebrate = false;
  String _feedbackMessage = '';
  Timer? _confettiTimer;
  Timer? _nextStepTimer;

  String _instruction = '';
  String _promptDisplay = '';
  List<ChoiceOption> _options = [];
  int _correctIdx = 0;

  List<String> _memoryCards = [];
  final Set<int> _matchedIndices = {};
  final List<int> _flippedIndices = [];
  bool _memoryLocked = false;

  final List<PuzzlePiece> _puzzlePieces = [];
  final Set<int> _placedPieces = {};

  MiniGameViewModel(this._audio, this._progressVm, this.gameId) {
    setupGame();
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

  MiniGameInfo get info => MiniGamesHubScreen.games.firstWhere(
        (g) => g.id == gameId,
        orElse: () => MiniGamesHubScreen.games.first,
      );

  int get level => _level;
  int get round => _round;
  int get score => _score;
  bool get levelComplete => _levelComplete;
  bool get celebrate => _celebrate;
  String get feedbackMessage => _feedbackMessage;
  String get instruction => _instruction;
  String get promptDisplay => _promptDisplay;
  List<ChoiceOption> get options => _options;
  List<String> get memoryCards => _memoryCards;
  Set<int> get matchedIndices => _matchedIndices;
  List<int> get flippedIndices => _flippedIndices;
  List<PuzzlePiece> get puzzlePieces => _puzzlePieces;
  Set<int> get placedPieces => _placedPieces;

  void speakInstruction() => _audio.speak(_instruction);

  void setupGame() {
    _levelComplete = false;
    _round = 1;
    _feedbackMessage = '';
    if (gameId == 'memory_card') {
      _setupMemoryGame();
    } else if (gameId == 'drag_puzzle') {
      _setupDragPuzzle();
    } else {
      _generateQuestionRound();
    }
    _safeNotify();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_disposed) _audio.speak(_instruction);
    });
  }

  void startNextLevel() {
    _level++;
    setupGame();
  }

  Future<void> onOptionTap(int idx) async {
    if (_levelComplete || _disposed) return;
    if (idx == _correctIdx) {
      _audio.playCorrect();
      _triggerConfetti();
      _score += 20;
      _feedbackMessage = AppStrings.gameFeedbackCorrect;
      _safeNotify();

      _nextStepTimer?.cancel();
      if (_round >= totalRounds) {
        _nextStepTimer = Timer(const Duration(milliseconds: 600), () {
          if (_disposed) return;
          _finishLevel();
        });
      } else {
        _nextStepTimer = Timer(const Duration(milliseconds: 700), () {
          if (_disposed) return;
          _round++;
          _generateQuestionRound();
          _safeNotify();
        });
      }
    } else {
      _audio.playWrong();
      _feedbackMessage = AppStrings.gameFeedbackRetry;
      _safeNotify();
    }
  }

  Future<void> onMemoryCardTap(int idx) async {
    final isMatched = _matchedIndices.contains(idx);
    final isFlipped = _flippedIndices.contains(idx) || isMatched;
    if (_memoryLocked || isFlipped || _disposed) return;

    _audio.playClick();
    _flippedIndices.add(idx);
    _safeNotify();

    if (_flippedIndices.length == 2) {
      _memoryLocked = true;
      final a = _flippedIndices[0];
      final b = _flippedIndices[1];
      if (_memoryCards[a] == _memoryCards[b]) {
        _audio.playCorrect();
        _matchedIndices.addAll([a, b]);
        _flippedIndices.clear();
        _score += 25;
        _memoryLocked = false;
        _safeNotify();
        if (_matchedIndices.length == _memoryCards.length) {
          _nextStepTimer?.cancel();
          _nextStepTimer = Timer(const Duration(milliseconds: 450), () {
            if (_disposed) return;
            _finishLevel();
          });
        }
      } else {
        _nextStepTimer?.cancel();
        _nextStepTimer = Timer(const Duration(milliseconds: 700), () {
          if (_disposed) return;
          _flippedIndices.clear();
          _memoryLocked = false;
          _safeNotify();
        });
      }
    }
  }

  Future<void> onPuzzleDrop(int droppedId, int slotId) async {
    if (_disposed) return;
    if (droppedId == slotId) {
      _audio.playCorrect();
      _placedPieces.add(slotId);
      _score += 25;
      _safeNotify();
      if (_placedPieces.length == 4) {
        _nextStepTimer?.cancel();
        _nextStepTimer = Timer(const Duration(milliseconds: 450), () {
          if (_disposed) return;
          _finishLevel();
        });
      }
    } else {
      _audio.playWrong();
    }
  }

  Future<void> _finishLevel() async {
    if (_disposed) return;
    _levelComplete = true;
    _safeNotify();
    _triggerConfetti();
    _audio.playAchievement();
    _audio.speak('Amazing! You finished level $_level with $_score points!');

    final categoryId = _resolveCategoryId();

    await _progressVm.recordGameScore(
      gameId: gameId,
      categoryId: categoryId,
      score: _score,
      starsEarned: 4,
    );
  }

  String _resolveCategoryId() {
    switch (gameId) {
      case 'memory_card':
        return 'memory_games';
      case 'drag_puzzle':
        return 'puzzles';
      case 'count_fruits':
      case 'missing_number':
        return 'numbers';
      case 'find_animal':
        return 'animals';
      case 'color_matching':
        return 'colors';
      case 'shape_sorting':
        return 'shapes';
      case 'word_matching':
        return 'basic_words';
      case 'odd_one_out':
        return 'general_knowledge';
      case 'match_alphabet':
      default:
        return 'alphabet';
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

  void _setupMemoryGame() {
    _instruction = AppStrings.memoryInstruction;
    const pool = ['🦁', '🐘', '🦜', '🐸', '🐵', '🦒'];
    final pairCount = (_level + 2).clamp(3, 6);
    final chosen = pool.take(pairCount).toList();
    _memoryCards = [...chosen, ...chosen]..shuffle(_rng);
    _matchedIndices.clear();
    _flippedIndices.clear();
    _memoryLocked = false;
  }

  void _setupDragPuzzle() {
    _instruction = AppStrings.dragPuzzleInstruction;
    _placedPieces.clear();
    final pieces = [
      PuzzlePiece(id: 0, emoji: '🌞', label: 'Sunny Sky'),
      PuzzlePiece(id: 1, emoji: '🌴', label: 'Palm Tree'),
      PuzzlePiece(id: 2, emoji: '🦁', label: 'Leo Lion'),
      PuzzlePiece(id: 3, emoji: '🌺', label: 'Flower'),
    ];
    _puzzlePieces
      ..clear()
      ..addAll(pieces..shuffle(_rng));
  }

  void _generateQuestionRound() {
    _feedbackMessage = '';
    switch (gameId) {
      case 'match_alphabet':
        const list = LearningContentData.alphabetItems;
        final target = list[_rng.nextInt(list.length)];
        final others = <ChoiceOption>[
          ChoiceOption(label: target.word, emoji: target.emoji, isCorrect: true)
        ];
        while (others.length < 3) {
          final cand = list[_rng.nextInt(list.length)];
          if (cand.letter != target.letter) {
            others.add(ChoiceOption(label: cand.word, emoji: cand.emoji));
          }
        }
        others.shuffle(_rng);
        _instruction = 'Match the letter ${target.letter} to its picture!';
        _promptDisplay = target.letter;
        _options = others;
        _correctIdx = others.indexWhere((o) => o.isCorrect);
        break;

      case 'count_fruits':
        const fruits = ['🍓', '🍎', '🍌', '🍊', '🍇'];
        final fruit = fruits[_rng.nextInt(fruits.length)];
        final count = 2 + _rng.nextInt(4 + _level);
        final nums = <int>{count};
        while (nums.length < 3) {
          nums.add(1 + _rng.nextInt(9 + _level));
        }
        final list = nums.toList()..shuffle(_rng);
        _instruction = 'Count the fruits and tap the right number!';
        _promptDisplay = List.generate(count, (_) => fruit).join(' ');
        _options = list
            .map((n) =>
                ChoiceOption(label: '$n', emoji: fruit, isCorrect: n == count))
            .toList();
        _correctIdx = _options.indexWhere((o) => o.isCorrect);
        break;

      case 'find_animal':
        const animals = LearningContentData.animalsList;
        final target = animals[_rng.nextInt(animals.length)];
        final opts = <ChoiceOption>[
          ChoiceOption(label: target.name, emoji: target.emoji, isCorrect: true)
        ];
        while (opts.length < 3) {
          final a = animals[_rng.nextInt(animals.length)];
          if (opts.every((o) => o.label != a.name)) {
            opts.add(ChoiceOption(label: a.name, emoji: a.emoji));
          }
        }
        opts.shuffle(_rng);
        _instruction = 'Find the animal that lives in ${target.habitat}!';
        _promptDisplay = '${target.soundText}\n(${target.habitat})';
        _options = opts;
        _correctIdx = opts.indexWhere((o) => o.isCorrect);
        break;

      case 'color_matching':
        const colors = LearningContentData.colorsList;
        final target = colors[_rng.nextInt(colors.length)];
        final opts = <ChoiceOption>[
          ChoiceOption(
              label: target.name,
              emoji: target.exampleEmoji,
              color: target.color,
              isCorrect: true)
        ];
        while (opts.length < 3) {
          final c = colors[_rng.nextInt(colors.length)];
          if (opts.every((o) => o.label != c.name)) {
            opts.add(ChoiceOption(
                label: c.name, emoji: c.exampleEmoji, color: c.color));
          }
        }
        opts.shuffle(_rng);
        _instruction = 'Tap the ${target.name} card!';
        _promptDisplay = target.name.toUpperCase();
        _options = opts;
        _correctIdx = opts.indexWhere((o) => o.isCorrect);
        break;

      case 'shape_sorting':
        const shapes = LearningContentData.shapesList;
        final target = shapes[_rng.nextInt(shapes.length)];
        final opts = <ChoiceOption>[
          ChoiceOption(
              label: target.name,
              emoji: target.realWorldEmoji,
              isCorrect: true)
        ];
        while (opts.length < 3) {
          final s = shapes[_rng.nextInt(shapes.length)];
          if (opts.every((o) => o.label != s.name)) {
            opts.add(ChoiceOption(label: s.name, emoji: s.realWorldEmoji));
          }
        }
        opts.shuffle(_rng);
        _instruction = target.sides > 0
            ? 'Which shape has ${target.sides} sides like a ${target.realWorldObject}?'
            : 'Which round or curved shape looks like a ${target.realWorldObject}?';
        _promptDisplay = '${target.realWorldEmoji} ${target.realWorldObject}';
        _options = opts;
        _correctIdx = opts.indexWhere((o) => o.isCorrect);
        break;

      case 'odd_one_out':
        const sets = [
          ('🍎', '🍌', '🚗', 'Which one is NOT a fruit?'),
          ('🦁', '🐘', '🏀', 'Which one is NOT an animal?'),
          ('🚗', '🚂', '🍓', 'Which one is NOT a vehicle?'),
          ('🐸', '🐢', '✈️', 'Which one flies in the sky?'),
          ('🐶', '🐱', '⭐', 'Which one shines in the sky?'),
        ];
        final item = sets[_rng.nextInt(sets.length)];
        final opts = [
          ChoiceOption(label: 'Choice A', emoji: item.$1),
          ChoiceOption(label: 'Choice B', emoji: item.$2),
          ChoiceOption(label: 'Choice C', emoji: item.$3, isCorrect: true),
        ]..shuffle(_rng);
        _instruction = item.$4;
        _promptDisplay = 'Spot the Odd One!';
        _options = opts;
        _correctIdx = opts.indexWhere((o) => o.isCorrect);
        break;

      case 'missing_number':
        final start = 1 + _rng.nextInt(15 * _level);
        final missingPos = 1 + _rng.nextInt(2);
        final ans = start + missingPos;
        final nums = <int>{ans};
        while (nums.length < 3) {
          nums.add((ans + _rng.nextInt(5) - 2).clamp(1, 100));
        }
        final seq = List.generate(
            4, (i) => i == missingPos ? '?' : '${start + i}');
        _instruction = 'Which number is missing in the sequence?';
        _promptDisplay = seq.join('   ');
        _options = (nums.toList()..shuffle(_rng))
            .map((n) =>
                ChoiceOption(label: '$n', emoji: '🔢', isCorrect: n == ans))
            .toList();
        _correctIdx = _options.indexWhere((o) => o.isCorrect);
        break;

      case 'word_matching':
      default:
        const words = [
          ('SUN', '☀️'),
          ('TREE', '🌳'),
          ('FROG', '🐸'),
          ('STAR', '⭐'),
          ('BOOK', '📖'),
          ('KITE', '🪁'),
        ];
        final target = words[_rng.nextInt(words.length)];
        final opts = <ChoiceOption>[
          ChoiceOption(label: target.$1, emoji: target.$2, isCorrect: true)
        ];
        while (opts.length < 3) {
          final w = words[_rng.nextInt(words.length)];
          if (opts.every((o) => o.label != w.$1)) {
            opts.add(ChoiceOption(label: w.$1, emoji: w.$2));
          }
        }
        opts.shuffle(_rng);
        _instruction = 'Tap the word that matches ${target.$2}!';
        _promptDisplay = target.$2;
        _options = opts;
        _correctIdx = opts.indexWhere((o) => o.isCorrect);
        break;
    }
  }
}
