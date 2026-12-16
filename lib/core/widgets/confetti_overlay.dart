import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ConfettiOverlay extends StatefulWidget {
  final bool trigger;

  const ConfettiOverlay({super.key, required this.trigger});

  @override
  State<ConfettiOverlay> createState() => _ConfettiOverlayState();
}

class _ConfettiOverlayState extends State<ConfettiOverlay>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  final List<_Particle> _particles = [];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );
    _generateParticles();
    if (widget.trigger) {
      _controller.forward(from: 0);
    }
  }

  @override
  void didUpdateWidget(covariant ConfettiOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.trigger && !oldWidget.trigger) {
      _generateParticles();
      _controller.forward(from: 0);
    }
  }

  void _generateParticles() {
    final rng = math.Random();
    const palette = [
      AppColors.sunshineYellow,
      AppColors.jungleGreen,
      AppColors.coralOrange,
      AppColors.skyBlue,
      AppColors.berryPink,
      AppColors.orchidPurple,
    ];
    _particles.clear();
    for (int i = 0; i < 42; i++) {
      _particles.add(
        _Particle(
          xRatio: rng.nextDouble(),
          speed: 0.45 + rng.nextDouble() * 0.7,
          drift: (rng.nextDouble() - 0.5) * 80,
          size: 7 + rng.nextDouble() * 7,
          color: palette[i % palette.length],
          spin: rng.nextDouble() * 6,
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          if (!_controller.isAnimating && _controller.value == 0) {
            return const SizedBox.shrink();
          }
          if (_controller.isCompleted) return const SizedBox.shrink();
          return CustomPaint(
            painter: _ConfettiPainter(
              progress: _controller.value,
              particles: _particles,
            ),
            size: Size.infinite,
          );
        },
      ),
    );
  }
}

class _Particle {
  final double xRatio;
  final double speed;
  final double drift;
  final double size;
  final Color color;
  final double spin;

  _Particle({
    required this.xRatio,
    required this.speed,
    required this.drift,
    required this.size,
    required this.color,
    required this.spin,
  });
}

class _ConfettiPainter extends CustomPainter {
  final double progress;
  final List<_Particle> particles;

  _ConfettiPainter({required this.progress, required this.particles});

  @override
  void paint(Canvas canvas, Size size) {
    final opacity = (1.0 - progress).clamp(0.0, 1.0);
    for (final p in particles) {
      final x = p.xRatio * size.width + p.drift * progress;
      final y = -20 + (size.height * 0.85 * p.speed * progress);
      final paint = Paint()..color = p.color.withValues(alpha: opacity);
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(p.spin + progress * 8);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
              center: Offset.zero, width: p.size, height: p.size * 0.55),
          const Radius.circular(2),
        ),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
