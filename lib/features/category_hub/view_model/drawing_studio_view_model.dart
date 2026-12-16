import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/services/audio_service.dart';
import '../../rewards/view_model/progress_view_model.dart';

class StrokeItem {
  final List<Offset> points;
  final Color color;
  final double width;
  StrokeItem(this.points, this.color, this.width);
}

class StickerStamp {
  final String emoji;
  final Offset position;
  StickerStamp(this.emoji, this.position);
}

class DrawingStudioViewModel extends ChangeNotifier {
  final JungleAudioService _audio;
  final ProgressViewModel _progressVm;

  bool _disposed = false;
  final List<StrokeItem> _strokes = [];
  final List<StickerStamp> _stickers = [];
  StrokeItem? _activeStroke;

  Color _brushColor = AppColors.jungleGreen;
  double _brushWidth = 10;
  String? _selectedSticker;
  bool _celebrate = false;
  Timer? _confettiTimer;

  DrawingStudioViewModel(this._audio, this._progressVm);

  @override
  void dispose() {
    _disposed = true;
    _confettiTimer?.cancel();
    _audio.clearScreenAudio();
    super.dispose();
  }

  void _safeNotify() {
    if (!_disposed) notifyListeners();
  }

  static const palette = [
    AppColors.jungleGreen,
    AppColors.coralOrange,
    AppColors.skyBlue,
    AppColors.sunshineYellow,
    AppColors.berryPink,
    AppColors.orchidPurple,
    AppColors.woodBrown,
    AppColors.inkBlack,
  ];

  static const stamps = ['🦁', '🦋', '🌴', '🌺', '⭐', '🐸'];

  List<StrokeItem> get strokes => _strokes;
  List<StickerStamp> get stickers => _stickers;
  Color get brushColor => _brushColor;
  double get brushWidth => _brushWidth;
  String? get selectedSticker => _selectedSticker;
  bool get celebrate => _celebrate;
  bool get canSave => _strokes.isNotEmpty || _stickers.isNotEmpty;

  void selectColor(Color color) {
    _audio.playClick();
    _selectedSticker = null;
    _brushColor = color;
    _safeNotify();
  }

  void toggleSticker(String emoji) {
    _audio.playClick();
    _selectedSticker = _selectedSticker == emoji ? null : emoji;
    _safeNotify();
  }

  void cycleBrushWidth() {
    _brushWidth = _brushWidth == 10 ? 18 : (_brushWidth == 18 ? 6 : 10);
    _safeNotify();
  }

  void undoLast() {
    if (_strokes.isNotEmpty) {
      _strokes.removeLast();
    } else if (_stickers.isNotEmpty) {
      _stickers.removeLast();
    }
    _safeNotify();
  }

  void clearCanvas() {
    _strokes.clear();
    _stickers.clear();
    _safeNotify();
  }

  void onTapCanvas(Offset pos) {
    if (_selectedSticker == null) return;
    _audio.playClick();
    _stickers.add(StickerStamp(_selectedSticker!, pos));
    _safeNotify();
  }

  void startStroke(Offset pos) {
    if (_selectedSticker != null) return;
    _activeStroke = StrokeItem([pos], _brushColor, _brushWidth);
    _strokes.add(_activeStroke!);
    _safeNotify();
  }

  void updateStroke(Offset pos) {
    if (_activeStroke == null) return;
    _activeStroke!.points.add(pos);
    _safeNotify();
  }

  void endStroke() {
    _activeStroke = null;
  }

  Future<void> saveArt() async {
    if (!canSave) return;
    _audio.playAchievement();
    _audio.speak(AppStrings.drawingSavedSpeech);
    _celebrate = true;
    _safeNotify();
    await _progressVm.completeLesson(
      categoryId: 'drawing',
      earnedStars: 4,
    );
    _confettiTimer?.cancel();
    _confettiTimer = Timer(const Duration(milliseconds: 1600), () {
      _celebrate = false;
      _safeNotify();
    });
  }
}
