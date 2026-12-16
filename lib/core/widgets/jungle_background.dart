import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class JungleBackground extends StatefulWidget {
  final Widget child;
  final double scrollOffset;
  final List<Color>? skyColors;
  final bool showFloatingLeaves;

  const JungleBackground({
    super.key,
    required this.child,
    this.scrollOffset = 0.0,
    this.skyColors,
    this.showFloatingLeaves = true,
  });

  @override
  State<JungleBackground> createState() => _JungleBackgroundState();
}

class _JungleBackgroundState extends State<JungleBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return CustomPaint(
                painter: _JungleSceneryPainter(
                  phase: _controller.value * 2 * math.pi,
                  scrollOffset: widget.scrollOffset,
                  skyColors: widget.skyColors ?? AppColors.defaultSkyColors,
                  showFloatingLeaves: widget.showFloatingLeaves,
                ),
              );
            },
          ),
        ),
        Positioned.fill(
          child: SafeArea(
            top: false,
            left: false,
            right: false,
            bottom: true,
            child: widget.child,
          ),
        ),
      ],
    );
  }
}

class _JungleSceneryPainter extends CustomPainter {
  final double phase;
  final double scrollOffset;
  final List<Color> skyColors;
  final bool showFloatingLeaves;

  _JungleSceneryPainter({
    required this.phase,
    required this.scrollOffset,
    required this.skyColors,
    required this.showFloatingLeaves,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final skyPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: skyColors,
      ).createShader(rect);
    canvas.drawRect(rect, skyPaint);

    // Warm 3D Sun glow
    final sunCenter = Offset(size.width * 0.84, size.height * 0.11);
    final sunGlow = Paint()
      ..shader = RadialGradient(
        colors: [
          AppColors.sunshineYellow.withValues(alpha: 0.9),
          AppColors.sunshineYellow.withValues(alpha: 0.25),
          AppColors.transparent,
        ],
      ).createShader(Rect.fromCircle(center: sunCenter, radius: 95));
    canvas.drawCircle(sunCenter, 95, sunGlow);
    canvas.drawCircle(
      sunCenter,
      34 + math.sin(phase) * 2,
      Paint()..color = AppColors.sunshineYellow,
    );

    // Parallax fluffy clouds
    final cloudShift = (scrollOffset * 0.12) % (size.width + 160);
    _drawCloud(
      canvas,
      Offset(size.width * 0.2 - cloudShift * 0.3 + math.sin(phase) * 8,
          size.height * 0.12),
      1.0,
    );
    _drawCloud(
      canvas,
      Offset(size.width * 0.62 - cloudShift * 0.2 + math.cos(phase) * 6,
          size.height * 0.18),
      0.8,
    );

    // Distant lush jungle hills (parallax layer 1)
    final p1 = (scrollOffset * 0.08).clamp(0.0, 60.0);
    final farHill = Path()
      ..moveTo(0, size.height * 0.72 - p1)
      ..quadraticBezierTo(size.width * 0.28, size.height * 0.62 - p1,
          size.width * 0.55, size.height * 0.70 - p1)
      ..quadraticBezierTo(size.width * 0.82, size.height * 0.78 - p1,
          size.width, size.height * 0.66 - p1)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      farHill,
      Paint()..color = AppColors.leafGreen.withValues(alpha: 0.55),
    );

    // Midground deep green hills (parallax layer 2)
    final p2 = (scrollOffset * 0.14).clamp(0.0, 80.0);
    final midHill = Path()
      ..moveTo(0, size.height * 0.81 - p2 * 0.5)
      ..quadraticBezierTo(size.width * 0.24, size.height * 0.74 - p2 * 0.5,
          size.width * 0.52, size.height * 0.80 - p2 * 0.5)
      ..quadraticBezierTo(size.width * 0.80, size.height * 0.86 - p2 * 0.5,
          size.width, size.height * 0.77 - p2 * 0.5)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      midHill,
      Paint()..color = AppColors.jungleGreen.withValues(alpha: 0.38),
    );

    // Hanging swaying vines
    _drawVine(canvas, const Offset(24, 0), 95, math.sin(phase) * 7, 1);
    _drawVine(canvas, Offset(size.width - 28, 0), 110, math.cos(phase) * 8, -1);

    // Foreground bushes, mushroom, flower
    _drawBush(canvas, Offset(size.width * 0.08, size.height * 0.96), 54,
        AppColors.deepForest.withValues(alpha: 0.28));
    _drawBush(canvas, Offset(size.width * 0.92, size.height * 0.95), 62,
        AppColors.deepForest.withValues(alpha: 0.28));
    _drawMushroom(canvas, Offset(size.width * 0.14, size.height * 0.94));
    _drawFlower(canvas, Offset(size.width * 0.86, size.height * 0.93),
        AppColors.berryPink);

    if (showFloatingLeaves) {
      for (int i = 0; i < 8; i++) {
        final fx = (size.width * ((i * 0.14 + 0.08) % 0.92)) +
            math.sin(phase + i * 1.1) * 14;
        final fy = (size.height * ((i * 0.13 + 0.15) % 0.75)) +
            math.cos(phase + i * 0.9) * 12;
        final alpha = 0.25 + 0.35 * ((math.sin(phase * 2 + i) + 1) / 2);
        canvas.drawCircle(
          Offset(fx, fy),
          4.5,
          Paint()..color = AppColors.sunshineYellow.withValues(alpha: alpha),
        );
      }

      // Animated jungle butterflies
      _drawButterfly(
        canvas,
        Offset(
          size.width * 0.22 + math.sin(phase * 1.2) * 26,
          size.height * 0.27 + math.cos(phase * 1.7) * 14,
        ),
        math.sin(phase * 6) * 0.45,
        AppColors.coralOrange,
      );
      _drawButterfly(
        canvas,
        Offset(
          size.width * 0.78 + math.cos(phase * 1.1) * 24,
          size.height * 0.44 + math.sin(phase * 1.5) * 16,
        ),
        math.cos(phase * 6) * 0.45,
        AppColors.berryPink,
      );
    }
  }

  void _drawButterfly(
      Canvas canvas, Offset center, double wingFlap, Color color) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    final wingW = (9.0 - wingFlap.abs() * 4.5).clamp(4.0, 10.0);
    final wingPaint = Paint()..color = color.withValues(alpha: 0.75);
    canvas.drawOval(
      Rect.fromCenter(center: Offset(-wingW * 0.7, -2), width: wingW, height: 11),
      wingPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset(wingW * 0.7, -2), width: wingW, height: 11),
      wingPaint,
    );
    canvas.drawLine(
      const Offset(0, -6),
      const Offset(0, 6),
      Paint()
        ..color = AppColors.deepForest.withValues(alpha: 0.65)
        ..strokeWidth = 2
        ..strokeCap = StrokeCap.round,
    );
    canvas.restore();
  }

  void _drawCloud(Canvas canvas, Offset center, double scale) {
    final p = Paint()..color = AppColors.pureWhite.withValues(alpha: 0.85);
    canvas.drawCircle(center, 22 * scale, p);
    canvas.drawCircle(center + Offset(-18 * scale, 6 * scale), 16 * scale, p);
    canvas.drawCircle(center + Offset(18 * scale, 6 * scale), 17 * scale, p);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
            center: center + Offset(0, 10 * scale),
            width: 52 * scale,
            height: 22 * scale),
        Radius.circular(14 * scale),
      ),
      p,
    );
  }

  void _drawVine(
      Canvas canvas, Offset start, double length, double sway, double dir) {
    final vinePaint = Paint()
      ..color = AppColors.deepForest.withValues(alpha: 0.45)
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(start.dx, start.dy)
      ..quadraticBezierTo(
        start.dx + sway * 0.5 + 10 * dir,
        start.dy + length * 0.5,
        start.dx + sway,
        start.dy + length,
      );
    canvas.drawPath(path, vinePaint);

    final leafPaint = Paint()
      ..color = AppColors.jungleGreen.withValues(alpha: 0.55);
    for (double t = 0.25; t <= 0.95; t += 0.3) {
      final lx = start.dx + sway * t;
      final ly = start.dy + length * t;
      canvas.save();
      canvas.translate(lx, ly);
      canvas.rotate(0.4 * dir + math.sin(phase + t) * 0.1);
      canvas.drawOval(const Rect.fromLTWH(0, -6, 18, 10), leafPaint);
      canvas.restore();
    }
  }

  void _drawBush(Canvas canvas, Offset c, double r, Color color) {
    final p = Paint()..color = color;
    canvas.drawCircle(c, r, p);
    canvas.drawCircle(c + Offset(-r * 0.6, r * 0.15), r * 0.75, p);
    canvas.drawCircle(c + Offset(r * 0.6, r * 0.15), r * 0.75, p);
  }

  void _drawMushroom(Canvas canvas, Offset base) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: base + const Offset(0, -8), width: 12, height: 18),
        const Radius.circular(6),
      ),
      Paint()..color = AppColors.warmCream,
    );
    final capRect = Rect.fromCenter(
        center: base + const Offset(0, -18), width: 32, height: 22);
    canvas.drawArc(
        capRect, math.pi, math.pi, true, Paint()..color = AppColors.coralOrange);
    canvas.drawCircle(
        base + const Offset(-6, -21), 3, Paint()..color = AppColors.pureWhite);
    canvas.drawCircle(
        base + const Offset(5, -23), 2.5, Paint()..color = AppColors.pureWhite);
  }

  void _drawFlower(Canvas canvas, Offset center, Color color) {
    final petalPaint = Paint()..color = color.withValues(alpha: 0.85);
    for (int i = 0; i < 5; i++) {
      final angle = (i * 2 * math.pi / 5) + phase * 0.1;
      final pos = center + Offset(math.cos(angle) * 9, math.sin(angle) * 9);
      canvas.drawCircle(pos, 6, petalPaint);
    }
    canvas.drawCircle(center, 5, Paint()..color = AppColors.sunshineYellow);
  }

  @override
  bool shouldRepaint(covariant _JungleSceneryPainter oldDelegate) =>
      oldDelegate.phase != phase || oldDelegate.scrollOffset != scrollOffset;
}
