import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/confetti_overlay.dart';
import '../../core/widgets/jungle_background.dart';
import '../../core/widgets/jungle_button.dart';
import '../../core/widgets/jungle_card.dart';
import '../../core/widgets/jungle_top_bar.dart';
import '../../data/services/audio_service.dart';
import '../rewards/view_model/progress_view_model.dart';
import '../settings/view_model/settings_view_model.dart';
import 'view_model/drawing_studio_view_model.dart';

class DrawingStudioScreen extends StatelessWidget {
  const DrawingStudioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => DrawingStudioViewModel(
        ctx.read<JungleAudioService>(),
        ctx.read<ProgressViewModel>(),
      ),
      child: Consumer<DrawingStudioViewModel>(
        builder: (_, vm, _) => Scaffold(
          body: Stack(
            children: [
              JungleBackground(
                child: Column(
                  children: [
                    const JungleTopBar(
                      title: AppStrings.drawingTitle,
                      speakHint: AppStrings.drawingVoiceHint,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: JungleCard(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children:
                                  DrawingStudioViewModel.palette.map((c) {
                                final active = vm.selectedSticker == null &&
                                    vm.brushColor == c;
                                return GestureDetector(
                                  onTap: () => vm.selectColor(c),
                                  child: AnimatedContainer(
                                    duration:
                                        const Duration(milliseconds: 180),
                                    width: active ? 34 : 28,
                                    height: active ? 34 : 28,
                                    decoration: BoxDecoration(
                                      color: c,
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: active
                                            ? AppColors.textDark
                                            : AppColors.cloudGrey,
                                        width: active ? 3 : 1.5,
                                      ),
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Text(AppStrings.drawingStampsLabel,
                                    style: AppTextStyles.bodySmall()),
                                Expanded(
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children:
                                          DrawingStudioViewModel.stamps.map((s) {
                                        final active = vm.selectedSticker == s;
                                        return GestureDetector(
                                          onTap: () => vm.toggleSticker(s),
                                          child: Container(
                                            margin:
                                                const EdgeInsets.only(right: 6),
                                            padding: const EdgeInsets.all(5),
                                            decoration: BoxDecoration(
                                              color: active
                                                  ? AppColors.sunshineYellow
                                                  : AppColors.softCream,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Text(s,
                                                style: const TextStyle(
                                                    fontSize: 20)),
                                          ),
                                        );
                                      }).toList(),
                                    ),
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.undo_rounded,
                                      color: AppColors.deepForest),
                                  onPressed: vm.undoLast,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Builder(builder: (ctx) {
                      final isHindi =
                          ctx.watch<SettingsViewModel>().isHindiMode;
                      final hintText = vm.selectedSticker != null
                          ? (isHindi
                              ? AppStrings.drawingStampActiveHintHi(
                                  vm.selectedSticker!)
                              : AppStrings.drawingStampActiveHint(
                                  vm.selectedSticker!))
                          : AppStrings.tr(
                              isHindi,
                              AppStrings.drawingCanvasHint,
                              AppStrings.drawingCanvasHintHi,
                            );
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.warmCream,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            hintText,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.bodySmall(
                                color: AppColors.deepForest),
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 8),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: JungleCard(
                          padding: EdgeInsets.zero,
                          borderColor: AppColors.coralOrange,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(24),
                            child: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTapDown: (d) =>
                                  vm.onTapCanvas(d.localPosition),
                              onPanStart: (d) =>
                                  vm.startStroke(d.localPosition),
                              onPanUpdate: (d) =>
                                  vm.updateStroke(d.localPosition),
                              onPanEnd: (_) => vm.endStroke(),
                              child: Stack(
                                children: [
                                  CustomPaint(
                                    painter: _DrawingPainter(strokes: vm.strokes),
                                    size: Size.infinite,
                                  ),
                                  ...vm.stickers.map(
                                    (st) => Positioned(
                                      left: st.position.dx - 20,
                                      top: st.position.dy - 20,
                                      child: Text(st.emoji,
                                          style:
                                              const TextStyle(fontSize: 38)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(14, 12, 14, 18),
                      child: Row(
                        children: [
                          Expanded(
                            child: JungleButton.coral(
                              label: AppStrings.clearLabel,
                              icon: Icons.delete_sweep_rounded,
                              onPressed: vm.clearCanvas,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: JungleButton.sky(
                              label: 'Size ${vm.brushWidth.toInt()}',
                              icon: Icons.brush_rounded,
                              onPressed: vm.cycleBrushWidth,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            flex: 2,
                            child: JungleButton(
                              label: AppStrings.drawingSaveBtn,
                              emoji: '🎨',
                              onPressed: vm.canSave ? vm.saveArt : null,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              ConfettiOverlay(trigger: vm.celebrate),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawingPainter extends CustomPainter {
  final List<StrokeItem> strokes;
  _DrawingPainter({required this.strokes});

  @override
  void paint(Canvas canvas, Size size) {
    for (final s in strokes) {
      if (s.points.isEmpty) continue;
      if (s.points.length == 1) {
        final dotPaint = Paint()
          ..color = s.color
          ..style = PaintingStyle.fill;
        canvas.drawCircle(s.points.first, s.width / 2, dotPaint);
        continue;
      }
      final p = Paint()
        ..color = s.color
        ..strokeWidth = s.width
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;
      final path = Path()..moveTo(s.points.first.dx, s.points.first.dy);
      for (int i = 1; i < s.points.length; i++) {
        path.lineTo(s.points[i].dx, s.points[i].dy);
      }
      canvas.drawPath(path, p);
    }
  }

  @override
  bool shouldRepaint(covariant _DrawingPainter oldDelegate) => true;
}
