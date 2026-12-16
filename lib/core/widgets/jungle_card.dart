import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/services/audio_service.dart';
import '../theme/app_colors.dart';

class JungleCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Gradient? gradient;
  final Color borderColor;
  final Color shadowColor;
  final double borderRadius;
  final EdgeInsetsGeometry padding;
  final bool showGlossHighlight;

  const JungleCard({
    super.key,
    required this.child,
    this.onTap,
    this.backgroundColor = AppColors.cardWhite,
    this.gradient,
    this.borderColor = AppColors.pureWhite,
    this.shadowColor = AppColors.cardShadow,
    this.borderRadius = 26,
    this.padding = const EdgeInsets.all(16),
    this.showGlossHighlight = true,
  });

  @override
  State<JungleCard> createState() => _JungleCardState();
}

class _JungleCardState extends State<JungleCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: widget.onTap == null
          ? null
          : (_) => setState(() => _pressed = true),
      onTapUp: widget.onTap == null
          ? null
          : (_) {
              setState(() => _pressed = false);
              context.read<JungleAudioService>().playClick();
              widget.onTap!();
            },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOutBack,
        child: Container(
          decoration: BoxDecoration(
            color: widget.gradient == null ? widget.backgroundColor : null,
            gradient: widget.gradient,
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: Border.all(
              color: widget.borderColor.withValues(alpha: 0.78),
              width: 2.3,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.shadowColor,
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
              BoxShadow(
                color: widget.shadowColor.withValues(alpha: 0.45),
                blurRadius: 0,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius:
                BorderRadius.circular((widget.borderRadius - 2).clamp(4, 40)),
            child: Stack(
              children: [
                if (widget.showGlossHighlight)
                  Positioned(
                    top: 0,
                    left: 14,
                    right: 14,
                    height: 12,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColors.pureWhite.withValues(alpha: 0.34),
                            AppColors.pureWhite.withValues(alpha: 0.0),
                          ],
                        ),
                        borderRadius: const BorderRadius.vertical(
                          bottom: Radius.circular(18),
                        ),
                      ),
                    ),
                  ),
                Material(
                  type: MaterialType.transparency,
                  child: Padding(
                    padding: widget.padding,
                    child: widget.child,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
