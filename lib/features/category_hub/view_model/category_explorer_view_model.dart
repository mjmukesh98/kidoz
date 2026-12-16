import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../../core/constants/learning_content_data.dart';
import '../../../data/services/audio_service.dart';
import '../../rewards/view_model/progress_view_model.dart';

class CategoryExplorerViewModel extends ChangeNotifier {
  final JungleAudioService _audio;
  final ProgressViewModel _progressVm;
  final String topicId;

  bool _disposed = false;
  bool _quizMode = false;
  int _quizIndex = 0;
  int? _selectedOptionIndex;
  bool _celebrate = false;
  Timer? _confettiTimer;
  Timer? _nextStepTimer;

  CategoryExplorerViewModel(this._audio, this._progressVm, this.topicId);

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

  ExplorerTopicData get topic =>
      LearningContentData.explorerTopics[topicId] ??
      LearningContentData.explorerTopics['fruits_vegetables']!;

  bool get quizMode => _quizMode;
  int get quizIndex => _quizIndex;
  int? get selectedOptionIndex => _selectedOptionIndex;
  bool get celebrate => _celebrate;
  ExplorerQuizQuestion get currentQuestion =>
      topic.quiz[_quizIndex % topic.quiz.length];

  void setQuizMode(bool isQuiz) {
    _audio.playClick();
    _quizMode = isQuiz;
    _selectedOptionIndex = null;
    _safeNotify();
  }

  Future<void> onCardTap(ExplorerLessonCard card) async {
    _audio.speak(card.spokenText);
    await _progressVm.completeLesson(
      categoryId: topic.id,
      earnedStars: 2,
    );
  }

  void speakQuestionPrompt() {
    _audio.speak(currentQuestion.prompt);
  }

  Future<void> answerQuiz(int idx) async {
    final q = currentQuestion;
    _selectedOptionIndex = idx;
    _safeNotify();
    if (idx == q.correctIndex) {
      _audio.playCorrect();
      _audio.speak('Awesome job! ${q.options[idx]} is right!');
      _triggerConfetti();
      await _progressVm.completeLesson(
        categoryId: topic.id,
        earnedStars: 3,
      );
      if (_disposed) return;
      _nextStepTimer?.cancel();
      _nextStepTimer = Timer(const Duration(milliseconds: 900), () {
        if (_disposed) return;
        _quizIndex = (_quizIndex + 1) % topic.quiz.length;
        _selectedOptionIndex = null;
        _safeNotify();
      });
    } else {
      _audio.playWrong();
      _audio.speak('Good try! Think carefully and try another!');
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
}
