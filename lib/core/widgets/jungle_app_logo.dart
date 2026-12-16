import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../constants/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class JungleAppLogo extends StatefulWidget {
  final double size;
  final bool showWordmark;
  final bool animate;

  const JungleAppLogo({
    super.key,
    this.size = 110,
    this.showWordmark = false,
    this.animate = true,
  });

  @override
  State<JungleAppLogo> createState() => _JungleAppLogoState();
}

class _JungleAppLogoState extends State<JungleAppLogo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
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
    final badge = AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final bob = widget.animate
            ? math.sin(_controller.value * math.pi) * (widget.size * 0.035)
            : 0.0;
        return Transform.translate(
          offset: Offset(0, -bob),
          child: child,
        );
      },
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: CustomPaint(
          painter: const JungleLogoPainter(),
        ),
      ),
    );

    if (!widget.showWordmark) return badge;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        badge,
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            gradient: AppColors.emeraldGradient,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: AppColors.pureWhite, width: 3),
            boxShadow: const [
              BoxShadow(
                color: AppColors.deepForest,
                offset: Offset(0, 6),
                blurRadius: 0,
              ),
            ],
          ),
          child: Column(
            children: [
              Text(
                AppStrings.appName,
                textAlign: TextAlign.center,
                style: AppTextStyles.displayLarge(color: AppColors.pureWhite),
              ),
              const SizedBox(height: 4),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.sunshineYellow,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  AppStrings.splashTagline,
                  style: AppTextStyles.bodySmall(color: AppColors.deepForest),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class JungleLogoPainter extends CustomPainter {
  final bool fullBleedIcon;

  const JungleLogoPainter({this.fullBleedIcon = false});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final c = Offset(w / 2, h / 2);

    final pad = fullBleedIcon ? 0.0 : w * 0.06;
    final bodyRect = Rect.fromLTWH(
      pad,
      pad,
      w - pad * 2,
      h - pad * (fullBleedIcon ? 0 : 2.3),
    );
    final corner = Radius.circular(w * (fullBleedIcon ? 0.22 : 0.26));

    // 3D Bottom extrusion shadow
    if (!fullBleedIcon) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          bodyRect.shift(Offset(0, h * 0.055)),
          corner,
        ),
        Paint()..color = AppColors.deepForest,
      );
    }

    // Outer white / gold rim
    final outerRRect = RRect.fromRectAndRadius(bodyRect, corner);
    canvas.drawRRect(
      outerRRect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.sunshineYellowLight,
            AppColors.sunshineYellow,
            AppColors.amberGold,
          ],
        ).createShader(bodyRect),
    );

    // Inner sky-to-jungle card
    final inset = w * 0.055;
    final innerRect = bodyRect.deflate(inset);
    final innerRRect = RRect.fromRectAndRadius(
      innerRect,
      Radius.circular(w * 0.19),
    );

    canvas.save();
    canvas.clipRRect(innerRRect);

    // Vibrant jungle sky backdrop
    canvas.drawRect(
      innerRect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.skyBlueBright,
            AppColors.jungleGreenBright,
            AppColors.jungleGreenDeep,
          ],
          stops: [0.0, 0.52, 1.0],
        ).createShader(innerRect),
    );

    // Warm glowing sun behind mascot
    canvas.drawCircle(
      Offset(c.dx, innerRect.top + innerRect.height * 0.34),
      innerRect.width * 0.34,
      Paint()..color = AppColors.sunshineYellow.withValues(alpha: 0.38),
    );

    // Left & right stylized jungle leaves
    final leafPaint = Paint()..color = AppColors.deepForest.withValues(alpha: 0.88);
    final leafHighlight = Paint()..color = AppColors.jungleGreen;

    final leftLeaf = Path()
      ..moveTo(innerRect.left - w * 0.02, innerRect.bottom)
      ..quadraticBezierTo(
        innerRect.left + innerRect.width * 0.08,
        innerRect.top + innerRect.height * 0.42,
        innerRect.left + innerRect.width * 0.32,
        innerRect.bottom - innerRect.height * 0.12,
      )
      ..close();
    canvas.drawPath(leftLeaf, leafPaint);

    final rightLeaf = Path()
      ..moveTo(innerRect.right + w * 0.02, innerRect.bottom)
      ..quadraticBezierTo(
        innerRect.right - innerRect.width * 0.08,
        innerRect.top + innerRect.height * 0.42,
        innerRect.right - innerRect.width * 0.32,
        innerRect.bottom - innerRect.height * 0.12,
      )
      ..close();
    canvas.drawPath(rightLeaf, leafPaint);

    // Foreground rolling hill
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(c.dx, innerRect.bottom + innerRect.height * 0.08),
        width: innerRect.width * 1.25,
        height: innerRect.height * 0.42,
      ),
      leafHighlight,
    );

    // Glossy top highlight arc
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(c.dx, innerRect.top + innerRect.height * 0.06),
        width: innerRect.width * 0.92,
        height: innerRect.height * 0.32,
      ),
      Paint()..color = AppColors.pureWhite.withValues(alpha: 0.24),
    );

    // Cute Leo the Lion Emblem in Center
    final lionCenter = Offset(c.dx, innerRect.top + innerRect.height * 0.53);
    final r = innerRect.width * 0.25;

    // Scalloped 3D mane
    final manePaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.25, -0.35),
        colors: const [AppColors.lionManeLight, AppColors.lionManeDark],
      ).createShader(Rect.fromCircle(center: lionCenter, radius: r * 1.35));

    for (var i = 0; i < 12; i++) {
      final angle = (i * math.pi * 2) / 12;
      final petal = Offset(
        lionCenter.dx + math.cos(angle) * r * 0.95,
        lionCenter.dy + math.sin(angle) * r * 0.95,
      );
      canvas.drawCircle(petal, r * 0.43, manePaint);
    }

    // Ears
    final earPaint = Paint()..color = AppColors.lionEar;
    canvas.drawCircle(
      lionCenter.translate(-r * 0.72, -r * 0.68),
      r * 0.27,
      earPaint,
    );
    canvas.drawCircle(
      lionCenter.translate(r * 0.72, -r * 0.68),
      r * 0.27,
      earPaint,
    );

    // Head
    canvas.drawCircle(
      lionCenter,
      r * 0.92,
      Paint()
        ..shader = RadialGradient(
          center: const Alignment(-0.3, -0.35),
          colors: const [AppColors.lionFaceLight, AppColors.sunshineYellowDark],
        ).createShader(Rect.fromCircle(center: lionCenter, radius: r * 0.92)),
    );

    // Muzzle
    canvas.drawOval(
      Rect.fromCenter(
        center: lionCenter.translate(0, r * 0.23),
        width: r * 0.96,
        height: r * 0.66,
      ),
      Paint()..color = AppColors.lionMuzzle,
    );

    // Eyes + catchlights
    final eyePaint = Paint()..color = AppColors.mascotFeatureDark;
    final glintPaint = Paint()..color = AppColors.pureWhite;
    for (final sign in [-1.0, 1.0]) {
      final eyePos = lionCenter.translate(sign * r * 0.34, -r * 0.14);
      canvas.drawCircle(eyePos, r * 0.14, eyePaint);
      canvas.drawCircle(
        eyePos.translate(-r * 0.04, -r * 0.04),
        r * 0.045,
        glintPaint,
      );
    }

    // Rosy cheeks
    final cheekPaint = Paint()..color = AppColors.blushCheek.withValues(alpha: 0.65);
    canvas.drawCircle(lionCenter.translate(-r * 0.56, r * 0.12), r * 0.15, cheekPaint);
    canvas.drawCircle(lionCenter.translate(r * 0.56, r * 0.12), r * 0.15, cheekPaint);

    // Nose
    final nosePath = Path()
      ..moveTo(lionCenter.dx, lionCenter.dy + r * 0.22)
      ..lineTo(lionCenter.dx - r * 0.16, lionCenter.dy + r * 0.04)
      ..lineTo(lionCenter.dx + r * 0.16, lionCenter.dy + r * 0.04)
      ..close();
    canvas.drawPath(nosePath, Paint()..color = AppColors.lionNose);

    // Happy smile
    final smilePaint = Paint()
      ..color = AppColors.lionNose
      ..style = PaintingStyle.stroke
      ..strokeWidth = (r * 0.08).clamp(1.2, 6.0)
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCenter(
        center: lionCenter.translate(-r * 0.13, r * 0.26),
        width: r * 0.26,
        height: r * 0.22,
      ),
      0.1,
      math.pi * 0.85,
      false,
      smilePaint,
    );
    canvas.drawArc(
      Rect.fromCenter(
        center: lionCenter.translate(r * 0.13, r * 0.26),
        width: r * 0.26,
        height: r * 0.22,
      ),
      0.1,
      math.pi * 0.85,
      false,
      smilePaint,
    );

    // Decorative stars at top corners
    _drawStar(
      canvas,
      Offset(innerRect.left + innerRect.width * 0.19,
          innerRect.top + innerRect.height * 0.22),
      r * 0.28,
      AppColors.sunshineYellow,
    );
    _drawStar(
      canvas,
      Offset(innerRect.right - innerRect.width * 0.19,
          innerRect.top + innerRect.height * 0.22),
      r * 0.24,
      AppColors.pureWhite.withValues(alpha: 0.9),
    );

    canvas.restore();
  }

  void _drawStar(Canvas canvas, Offset center, double radius, Color color) {
    final path = Path();
    const points = 5;
    for (var i = 0; i < points * 2; i++) {
      final rad = i.isEven ? radius : radius * 0.45;
      final angle = -math.pi / 2 + (i * math.pi) / points;
      final pt = Offset(
        center.dx + math.cos(angle) * rad,
        center.dy + math.sin(angle) * rad,
      );
      if (i == 0) {
        path.moveTo(pt.dx, pt.dy);
      } else {
        path.lineTo(pt.dx, pt.dy);
      }
    }
    path.close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant JungleLogoPainter oldDelegate) =>
      oldDelegate.fullBleedIcon != fullBleedIcon;
}
