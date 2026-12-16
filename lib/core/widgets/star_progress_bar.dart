import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class StarProgressBar extends StatelessWidget {
  final double progress;
  final Color fillColor;
  final Color trackColor;
  final double height;

  const StarProgressBar({
    super.key,
    required this.progress,
    this.fillColor = AppColors.sunshineYellow,
    this.trackColor = AppColors.subtleTrack,
    this.height = 16,
  });

  @override
  Widget build(BuildContext context) {
    final clamped = progress.clamp(0.0, 1.0);
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        return Container(
          height: height,
          decoration: BoxDecoration(
            color: trackColor,
            borderRadius: BorderRadius.circular(height),
            border: Border.all(
              color: AppColors.pureWhite.withValues(alpha: 0.55),
              width: 1.5,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(height),
            child: Stack(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeOutCubic,
                  width: w * clamped,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        fillColor.withValues(alpha: 0.85),
                        fillColor,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(height),
                  ),
                ),
                Positioned(
                  top: 2,
                  left: 8,
                  right: 8,
                  height: height * 0.28,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.pureWhite.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(height),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
