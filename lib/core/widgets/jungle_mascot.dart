import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class JungleMascot extends StatefulWidget {
  final String speciesId;
  final double size;
  final bool animate;
  final VoidCallback? onTap;

  const JungleMascot({
    super.key,
    required this.speciesId,
    this.size = 110,
    this.animate = true,
    this.onTap,
  });

  @override
  State<JungleMascot> createState() => _JungleMascotState();
}

class _JungleMascotState extends State<JungleMascot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    );
    if (widget.animate) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final bob = widget.animate
              ? math.sin(_controller.value * math.pi) * (widget.size * 0.04)
              : 0.0;
          final blink = widget.animate && _controller.value > 0.92;
          return Transform.translate(
            offset: Offset(0, -bob),
            child: SizedBox(
              width: widget.size,
              height: widget.size,
              child: CustomPaint(
                painter: _Mascot3DPainter(
                  speciesId: widget.speciesId,
                  blink: blink,
                  breath: _controller.value,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _Mascot3DPainter extends CustomPainter {
  final String speciesId;
  final bool blink;
  final double breath;

  _Mascot3DPainter({
    required this.speciesId,
    required this.blink,
    required this.breath,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2 + size.height * 0.04);
    final r = size.width * 0.36;

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height * 0.92),
        width: r * 1.4,
        height: r * 0.32,
      ),
      Paint()..color = AppColors.deepForest.withValues(alpha: 0.18),
    );

    switch (speciesId) {
      case 'monkey':
        _drawMonkey(canvas, c, r);
        break;
      case 'elephant':
        _drawElephant(canvas, c, r);
        break;
      case 'parrot':
        _drawParrot(canvas, c, r);
        break;
      case 'frog':
        _drawFrog(canvas, c, r);
        break;
      case 'giraffe':
        _drawGiraffe(canvas, c, r);
        break;
      case 'lion':
      default:
        _drawLion(canvas, c, r);
        break;
    }
  }

  Paint _spherePaint(Offset c, double r, Color light, Color dark) {
    return Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.35, -0.4),
        radius: 0.95,
        colors: [light, dark],
      ).createShader(Rect.fromCircle(center: c, radius: r));
  }

  void _drawFaceFeatures(Canvas canvas, Offset c, double r) {
    final eyeY = c.dy - r * 0.1;
    final eyeDx = r * 0.34;
    if (blink) {
      final p = Paint()
        ..color = AppColors.mascotFeatureDark
        ..strokeWidth = r * 0.08
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;
      canvas.drawLine(Offset(c.dx - eyeDx - r * 0.09, eyeY),
          Offset(c.dx - eyeDx + r * 0.09, eyeY), p);
      canvas.drawLine(Offset(c.dx + eyeDx - r * 0.09, eyeY),
          Offset(c.dx + eyeDx + r * 0.09, eyeY), p);
    } else {
      for (final sign in [-1, 1]) {
        final ec = Offset(c.dx + sign * eyeDx, eyeY);
        canvas.drawCircle(ec, r * 0.14, Paint()..color = AppColors.pureWhite);
        canvas.drawCircle(ec, r * 0.09, Paint()..color = AppColors.mascotPupil);
        canvas.drawCircle(ec + Offset(-r * 0.03, -r * 0.03), r * 0.035,
            Paint()..color = AppColors.pureWhite);
      }
    }
    final cheek = Paint()..color = AppColors.blushCheek.withValues(alpha: 0.55);
    canvas.drawOval(
        Rect.fromCenter(
            center: Offset(c.dx - r * 0.48, c.dy + r * 0.16),
            width: r * 0.24,
            height: r * 0.15),
        cheek);
    canvas.drawOval(
        Rect.fromCenter(
            center: Offset(c.dx + r * 0.48, c.dy + r * 0.16),
            width: r * 0.24,
            height: r * 0.15),
        cheek);

    final smilePaint = Paint()
      ..color = AppColors.mascotFeatureDark
      ..strokeWidth = r * 0.07
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final smileRect = Rect.fromCenter(
        center: Offset(c.dx, c.dy + r * 0.22),
        width: r * 0.38,
        height: r * 0.24);
    canvas.drawArc(smileRect, 0.15 * math.pi, 0.7 * math.pi, false, smilePaint);
  }

  void _drawLion(Canvas canvas, Offset c, double r) {
    final manePaint = _spherePaint(
        c, r * 1.25, AppColors.lionManeLight, AppColors.lionManeDark);
    for (int i = 0; i < 12; i++) {
      final a = i * (2 * math.pi / 12) + breath * 0.05;
      canvas.drawCircle(
          c + Offset(math.cos(a) * r * 0.92, math.sin(a) * r * 0.92),
          r * 0.34,
          manePaint);
    }
    final earP = Paint()..color = AppColors.lionEar;
    canvas.drawCircle(c + Offset(-r * 0.68, -r * 0.68), r * 0.24, earP);
    canvas.drawCircle(c + Offset(r * 0.68, -r * 0.68), r * 0.24, earP);
    canvas.drawCircle(
        c, r * 0.88, _spherePaint(c, r, AppColors.lionFaceLight, AppColors.amberGold));
    canvas.drawOval(
      Rect.fromCenter(
          center: c + Offset(0, r * 0.24), width: r * 0.72, height: r * 0.48),
      Paint()..color = AppColors.lionMuzzle,
    );
    canvas.drawOval(
      Rect.fromCenter(
          center: c + Offset(0, r * 0.08), width: r * 0.24, height: r * 0.16),
      Paint()..color = AppColors.lionNose,
    );
    _drawFaceFeatures(canvas, c, r * 0.86);
  }

  void _drawMonkey(Canvas canvas, Offset c, double r) {
    final earOut = Paint()..color = AppColors.woodBrown;
    final earIn = Paint()..color = AppColors.monkeySkin;
    for (final s in [-1.0, 1.0]) {
      canvas.drawCircle(c + Offset(s * r * 0.9, -r * 0.1), r * 0.32, earOut);
      canvas.drawCircle(c + Offset(s * r * 0.9, -r * 0.1), r * 0.18, earIn);
    }
    canvas.drawCircle(
        c, r * 0.88, _spherePaint(c, r, AppColors.monkeyFurLight, AppColors.monkeyFurDark));
    canvas.drawOval(
      Rect.fromCenter(
          center: c + Offset(0, r * 0.24), width: r * 1.1, height: r * 0.72),
      Paint()..color = AppColors.monkeyFace,
    );
    canvas.drawCircle(c + Offset(-r * 0.22, -r * 0.14), r * 0.34,
        Paint()..color = AppColors.monkeyFace);
    canvas.drawCircle(c + Offset(r * 0.22, -r * 0.14), r * 0.34,
        Paint()..color = AppColors.monkeyFace);
    canvas.drawOval(
      Rect.fromCenter(
          center: c + Offset(0, r * 0.08), width: r * 0.2, height: r * 0.12),
      Paint()..color = AppColors.woodBrownDark,
    );
    _drawFaceFeatures(canvas, c, r * 0.85);
  }

  void _drawElephant(Canvas canvas, Offset c, double r) {
    final earP = _spherePaint(
        c, r * 1.3, AppColors.elephantEarLight, AppColors.elephantEarDark);
    canvas.drawOval(
        Rect.fromCenter(
            center: c + Offset(-r * 0.85, 0), width: r * 0.8, height: r * 1.15),
        earP);
    canvas.drawOval(
        Rect.fromCenter(
            center: c + Offset(r * 0.85, 0), width: r * 0.8, height: r * 1.15),
        earP);
    canvas.drawCircle(
        c, r * 0.86, _spherePaint(c, r, AppColors.elephantBodyLight, AppColors.skyBlue));
    _drawFaceFeatures(canvas, c, r * 0.85);
    final trunkPaint = Paint()
      ..color = AppColors.elephantTrunk
      ..strokeWidth = r * 0.28
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final path = Path()
      ..moveTo(c.dx, c.dy + r * 0.08)
      ..quadraticBezierTo(c.dx, c.dy + r * 0.56, c.dx + r * 0.28, c.dy + r * 0.52);
    canvas.drawPath(path, trunkPaint);
  }

  void _drawParrot(Canvas canvas, Offset c, double r) {
    canvas.drawOval(
        Rect.fromCenter(
            center: c + Offset(-r * 0.1, -r * 0.95),
            width: r * 0.28,
            height: r * 0.45),
        Paint()..color = AppColors.coralOrange);
    canvas.drawOval(
        Rect.fromCenter(
            center: c + Offset(r * 0.12, -r * 0.88),
            width: r * 0.24,
            height: r * 0.4),
        Paint()..color = AppColors.sunshineYellow);
    canvas.drawCircle(
        c, r * 0.86, _spherePaint(c, r, AppColors.parrotLight, AppColors.jungleGreenDeep));
    canvas.drawOval(
      Rect.fromCenter(
          center: c + Offset(0, -r * 0.04), width: r * 1.15, height: r * 0.65),
      Paint()..color = AppColors.pureWhite.withValues(alpha: 0.9),
    );
    _drawFaceFeatures(canvas, c, r * 0.82);
    final beak = Path()
      ..moveTo(c.dx - r * 0.18, c.dy + r * 0.08)
      ..lineTo(c.dx + r * 0.18, c.dy + r * 0.08)
      ..quadraticBezierTo(c.dx + r * 0.1, c.dy + r * 0.46, c.dx, c.dy + r * 0.42)
      ..close();
    canvas.drawPath(beak, Paint()..color = AppColors.sunshineYellow);
  }

  void _drawFrog(Canvas canvas, Offset c, double r) {
    final green = _spherePaint(c, r, AppColors.frogLight, AppColors.frogDark);
    canvas.drawCircle(c + Offset(-r * 0.44, -r * 0.68), r * 0.3, green);
    canvas.drawCircle(c + Offset(r * 0.44, -r * 0.68), r * 0.3, green);
    canvas.drawOval(
        Rect.fromCenter(
            center: c + Offset(0, r * 0.05), width: r * 1.85, height: r * 1.45),
        green);
    canvas.drawOval(
        Rect.fromCenter(
            center: c + Offset(0, r * 0.36), width: r * 1.25, height: r * 0.65),
        Paint()..color = AppColors.mintSuccess);
    _drawFaceFeatures(canvas, c + Offset(0, -r * 0.45), r * 0.95);
  }

  void _drawGiraffe(Canvas canvas, Offset c, double r) {
    final hornP = Paint()
      ..color = AppColors.woodBrown
      ..strokeWidth = r * 0.12
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
        c + Offset(-r * 0.25, -r * 0.7), c + Offset(-r * 0.32, -r * 1.05), hornP);
    canvas.drawLine(
        c + Offset(r * 0.25, -r * 0.7), c + Offset(r * 0.32, -r * 1.05), hornP);
    canvas.drawCircle(
        c + Offset(-r * 0.32, -r * 1.08), r * 0.12, Paint()..color = AppColors.woodBrown);
    canvas.drawCircle(
        c + Offset(r * 0.32, -r * 1.08), r * 0.12, Paint()..color = AppColors.woodBrown);
    canvas.drawOval(
      Rect.fromCenter(center: c, width: r * 1.55, height: r * 1.75),
      _spherePaint(c, r, AppColors.sunshineYellowLight, AppColors.amberGold),
    );
    canvas.drawCircle(c + Offset(-r * 0.45, -r * 0.38), r * 0.15,
        Paint()..color = AppColors.giraffeSpot);
    canvas.drawCircle(c + Offset(r * 0.42, -r * 0.42), r * 0.12,
        Paint()..color = AppColors.giraffeSpot);
    canvas.drawOval(
      Rect.fromCenter(
          center: c + Offset(0, r * 0.38), width: r * 1.0, height: r * 0.62),
      Paint()..color = AppColors.giraffeMuzzle,
    );
    _drawFaceFeatures(canvas, c, r * 0.85);
  }

  @override
  bool shouldRepaint(covariant _Mascot3DPainter oldDelegate) =>
      oldDelegate.speciesId != speciesId ||
      oldDelegate.blink != blink ||
      oldDelegate.breath != breath;
}
