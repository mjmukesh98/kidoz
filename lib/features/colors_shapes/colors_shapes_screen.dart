import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/confetti_overlay.dart';
import '../../core/widgets/jungle_background.dart';
import '../../core/widgets/jungle_card.dart';
import '../../core/widgets/jungle_top_bar.dart';
import '../../core/widgets/star_progress_bar.dart';
import '../../data/models/color_shape_item.dart';
import '../../data/services/audio_service.dart';
import '../rewards/view_model/progress_view_model.dart';
import 'view_model/colors_shapes_view_model.dart';

class ColorsShapesScreen extends StatefulWidget {
  final int initialTab;
  const ColorsShapesScreen({super.key, this.initialTab = 0});

  @override
  State<ColorsShapesScreen> createState() => _ColorsShapesScreenState();
}

class _ColorsShapesScreenState extends State<ColorsShapesScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 4,
      vsync: this,
      initialIndex: widget.initialTab.clamp(0, 3),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Color _readableShapeAccent(Color c) {
    if (c == AppColors.sunshineYellow || c == AppColors.amberGold) {
      return AppColors.amberGoldDark;
    }
    return c;
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => ColorsShapesViewModel(
        ctx.read<JungleAudioService>(),
        ctx.read<ProgressViewModel>(),
      ),
      child: Consumer<ColorsShapesViewModel>(
        builder: (context, vm, _) {
          final catProgressMap =
              context.watch<ProgressViewModel>().progress.categoryProgress;
          final combinedPct = (((catProgressMap['colors'] ?? 0.0) +
                      (catProgressMap['shapes'] ?? 0.0)) /
                  2.0)
              .clamp(0.0, 1.0);

          return Scaffold(
            body: Stack(
              children: [
                JungleBackground(
                  skyColors: AppColors.colorsShapesSky,
                  child: Column(
                    children: [
                      const JungleTopBar(
                        title: AppStrings.colorsShapesTitle,
                        speakHint: AppStrings.colorsShapesVoiceHint,
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: StarProgressBar(
                                progress: combinedPct,
                                height: 10,
                                fillColor: AppColors.berryPink,
                                trackColor:
                                    AppColors.pureWhite.withValues(alpha: 0.7),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppColors.pureWhite,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${(combinedPct * 100).round()}% ⭐',
                                style: AppTextStyles.bodySmall(
                                    color: AppColors.deepForest),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.pureWhite.withValues(alpha: 0.92),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                                color: AppColors.berryPink, width: 2),
                          ),
                          child: TabBar(
                            controller: _tabController,
                            indicator: BoxDecoration(
                              color: AppColors.berryPink,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            indicatorSize: TabBarIndicatorSize.tab,
                            labelColor: AppColors.pureWhite,
                            unselectedLabelColor: AppColors.deepForest,
                            labelStyle: AppTextStyles.bodySmall(),
                            dividerColor: AppColors.transparent,
                            tabs: const [
                              Tab(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(AppStrings.colorsTab),
                                ),
                              ),
                              Tab(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(AppStrings.shapesTab),
                                ),
                              ),
                              Tab(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(AppStrings.dragDropTab),
                                ),
                              ),
                              Tab(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(AppStrings.quizTab),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: TabBarView(
                          controller: _tabController,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            _buildColorsTab(vm),
                            _buildShapesTab(vm),
                            _buildDragMatchTab(vm),
                            _buildQuizTab(vm),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                ConfettiOverlay(trigger: vm.celebrate),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildColorsTab(ColorsShapesViewModel vm) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      itemCount: vm.colors.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 0.88,
      ),
      itemBuilder: (_, i) {
        final item = vm.colors[i];
        final isLight = item.name == 'White' || item.name == 'Yellow';
        final isWhiteCard = item.name == 'White';
        return JungleCard(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [item.color.withValues(alpha: 0.9), item.color],
          ),
          shadowColor: item.darkShade,
          borderColor: isWhiteCard ? AppColors.cloudGrey : AppColors.pureWhite,
          onTap: () => vm.onColorTap(item),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  color: isWhiteCard
                      ? AppColors.periwinkleTint
                      : AppColors.pureWhite.withValues(alpha: 0.94),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: item.darkShade.withValues(alpha: 0.3),
                    width: 1.5,
                  ),
                ),
                child: Center(
                  child: Text(item.exampleEmoji,
                      style: const TextStyle(fontSize: 32)),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                item.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.headline(
                  color: isLight ? AppColors.textDark : AppColors.pureWhite,
                ),
              ),
              Text(
                item.exampleObject,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bodySmall(
                  color: isLight
                      ? AppColors.textMuted
                      : AppColors.pureWhite.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildShapesTab(ColorsShapesViewModel vm) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      itemCount: vm.shapes.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        childAspectRatio: 0.86,
      ),
      itemBuilder: (_, i) {
        final item = vm.shapes[i];
        final accent = _readableShapeAccent(item.color);
        return JungleCard(
          backgroundColor: AppColors.pureWhite,
          borderColor: accent,
          shadowColor: accent.withValues(alpha: 0.35),
          onTap: () => vm.onShapeTap(item),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 62,
                height: 62,
                child: CustomPaint(
                  painter: _Shape3DPainter(kind: item.kind, color: item.color),
                ),
              ),
              const SizedBox(height: 8),
              Text(item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.headline(color: AppColors.deepForest)),
              const SizedBox(height: 4),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  item.sides > 0
                      ? '${item.sides} ${AppStrings.shapesSidesUnit}'
                      : AppStrings.shapesRoundBadge,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodySmall(color: accent),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${item.realWorldEmoji} ${item.realWorldObject}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.bodySmall(),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDragMatchTab(ColorsShapesViewModel vm) {
    final activeShapes = vm.shapes.take(4).toList();
    final shuffledTargets = activeShapes.reversed.toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      children: [
        Text(
          AppStrings.dragShapePrompt,
          textAlign: TextAlign.center,
          style: AppTextStyles.headline(color: AppColors.deepForest),
        ),
        const SizedBox(height: 16),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          alignment: WrapAlignment.center,
          children: activeShapes.map((shape) {
            final done = vm.matchedShapes.contains(shape.kind);
            if (done) {
              return const SizedBox(
                width: 72,
                height: 72,
                child: Center(
                    child: Text('✅', style: TextStyle(fontSize: 32))),
              );
            }
            final accent = _readableShapeAccent(shape.color);
            final shapeWidget = Container(
              width: 74,
              height: 74,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.pureWhite,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: accent, width: 2.5),
                boxShadow: [
                  BoxShadow(
                    color: accent.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: CustomPaint(
                painter: _Shape3DPainter(kind: shape.kind, color: shape.color),
              ),
            );
            return Draggable<ShapeKind>(
              data: shape.kind,
              feedback:
                  Material(color: AppColors.transparent, child: shapeWidget),
              childWhenDragging: Opacity(opacity: 0.3, child: shapeWidget),
              child: shapeWidget,
            );
          }).toList(),
        ),
        const SizedBox(height: 22),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          mainAxisSpacing: 14,
          crossAxisSpacing: 14,
          childAspectRatio: 1.15,
          children: shuffledTargets.map((target) {
            final matched = vm.matchedShapes.contains(target.kind);
            final accent = _readableShapeAccent(target.color);
            return DragTarget<ShapeKind>(
              onAcceptWithDetails: (details) =>
                  vm.onShapeDrop(details.data, target),
              builder: (context, candidates, rejected) {
                final hovering = candidates.isNotEmpty;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    color: matched
                        ? AppColors.mintSuccess
                        : (hovering
                            ? AppColors.warmCream
                            : AppColors.pureWhite.withValues(alpha: 0.9)),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: matched
                          ? AppColors.jungleGreen
                          : accent.withValues(alpha: 0.7),
                      width: hovering ? 3.5 : 2.5,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 54,
                        height: 54,
                        child: CustomPaint(
                          painter: _Shape3DPainter(
                            kind: target.kind,
                            color: matched
                                ? target.color
                                : AppColors.disabledLight,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(target.name, style: AppTextStyles.title()),
                    ],
                  ),
                );
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildQuizTab(ColorsShapesViewModel vm) {
    final target = vm.quizTarget;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
      children: [
        JungleCard(
          backgroundColor: AppColors.pureWhite,
          borderColor: AppColors.skyBlue,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(AppStrings.tapColorQuizPrompt(target.name),
                  textAlign: TextAlign.center,
                  style: AppTextStyles.displayMedium(
                      color: AppColors.deepForest)),
              const SizedBox(height: 8),
              Text('Hint: ${target.exampleEmoji} ${target.exampleObject}',
                  style: AppTextStyles.body()),
            ],
          ),
        ),
        const SizedBox(height: 20),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 3,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          children: vm.quizOptions.map((idx) {
            final c = vm.colors[idx];
            final isWhiteTile = c.name == 'White';
            return JungleCard(
              backgroundColor: c.color,
              shadowColor: c.darkShade,
              borderColor:
                  isWhiteTile ? AppColors.cloudGrey : AppColors.pureWhite,
              padding: const EdgeInsets.all(8),
              onTap: () => vm.answerColorQuiz(idx),
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      color: isWhiteTile
                          ? AppColors.periwinkleTint
                          : AppColors.pureWhite.withValues(alpha: 0.94),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: c.darkShade.withValues(alpha: 0.28),
                        width: 1.5,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        c.exampleEmoji,
                        style: const TextStyle(fontSize: 30),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _Shape3DPainter extends CustomPainter {
  final ShapeKind kind;
  final Color color;

  _Shape3DPainter({required this.kind, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = math.min(size.width, size.height) * 0.44;
    final baseColor = color == AppColors.sunshineYellow
        ? AppColors.amberGold
        : color;
    final paint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.35, -0.35),
        radius: 1.0,
        colors: [
          Color.lerp(baseColor, AppColors.pureWhite, 0.3)!,
          baseColor,
        ],
      ).createShader(Rect.fromCircle(center: c, radius: r));

    switch (kind) {
      case ShapeKind.circle:
        canvas.drawCircle(c, r, paint);
        break;
      case ShapeKind.oval:
        canvas.drawOval(
            Rect.fromCenter(center: c, width: r * 2.1, height: r * 1.4), paint);
        break;
      case ShapeKind.square:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: c, width: r * 1.75, height: r * 1.75),
            const Radius.circular(8),
          ),
          paint,
        );
        break;
      case ShapeKind.rectangle:
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(center: c, width: r * 2.1, height: r * 1.3),
            const Radius.circular(8),
          ),
          paint,
        );
        break;
      case ShapeKind.triangle:
        final p = Path()
          ..moveTo(c.dx, c.dy - r)
          ..lineTo(c.dx + r, c.dy + r * 0.85)
          ..lineTo(c.dx - r, c.dy + r * 0.85)
          ..close();
        canvas.drawPath(p, paint);
        break;
      case ShapeKind.diamond:
        final p = Path()
          ..moveTo(c.dx, c.dy - r)
          ..lineTo(c.dx + r * 0.8, c.dy)
          ..lineTo(c.dx, c.dy + r)
          ..lineTo(c.dx - r * 0.8, c.dy)
          ..close();
        canvas.drawPath(p, paint);
        break;
      case ShapeKind.star:
        final p = Path();
        for (int i = 0; i < 10; i++) {
          final rad = i.isEven ? r : r * 0.45;
          final a = -math.pi / 2 + i * math.pi / 5;
          final pt = Offset(c.dx + math.cos(a) * rad, c.dy + math.sin(a) * rad);
          if (i == 0) {
            p.moveTo(pt.dx, pt.dy);
          } else {
            p.lineTo(pt.dx, pt.dy);
          }
        }
        p.close();
        canvas.drawPath(p, paint);
        break;
      case ShapeKind.heart:
        final p = Path()
          ..moveTo(c.dx, c.dy + r * 0.8)
          ..cubicTo(c.dx - r * 1.35, c.dy + r * 0.05, c.dx - r * 0.75,
              c.dy - r * 1.05, c.dx, c.dy - r * 0.32)
          ..cubicTo(c.dx + r * 0.75, c.dy - r * 1.05, c.dx + r * 1.35,
              c.dy + r * 0.05, c.dx, c.dy + r * 0.8);
        canvas.drawPath(p, paint);
        break;
    }
  }

  @override
  bool shouldRepaint(covariant _Shape3DPainter oldDelegate) =>
      oldDelegate.kind != kind || oldDelegate.color != color;
}
