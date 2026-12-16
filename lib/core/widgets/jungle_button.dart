import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/services/audio_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class JungleButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final String? emoji;
  final Color topColor;
  final Color bottomColor;
  final Color shadowColor;
  final Color textColor;
  final double height;
  final double? width;
  final double borderRadius;
  final double fontSize;

  const JungleButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.emoji,
    this.topColor = AppColors.jungleGreen,
    this.bottomColor = AppColors.jungleGreenDark,
    this.shadowColor = AppColors.deepForest,
    this.textColor = AppColors.pureWhite,
    this.height = 58,
    this.width,
    this.borderRadius = 22,
    this.fontSize = 19,
  });

  factory JungleButton.sun({
    required String label,
    required VoidCallback? onPressed,
    IconData? icon,
    String? emoji,
    double height = 58,
    double? width,
  }) =>
      JungleButton(
        label: label,
        onPressed: onPressed,
        icon: icon,
        emoji: emoji,
        topColor: AppColors.sunshineYellowSoft,
        bottomColor: AppColors.sunshineYellow,
        shadowColor: AppColors.sunshineYellowDark,
        textColor: AppColors.textDark,
        height: height,
        width: width,
      );

  factory JungleButton.coral({
    required String label,
    required VoidCallback? onPressed,
    IconData? icon,
    String? emoji,
    double height = 58,
    double? width,
  }) =>
      JungleButton(
        label: label,
        onPressed: onPressed,
        icon: icon,
        emoji: emoji,
        topColor: AppColors.coralOrangeLight,
        bottomColor: AppColors.coralOrange,
        shadowColor: AppColors.coralOrangeDark,
        textColor: AppColors.pureWhite,
        height: height,
        width: width,
      );

  factory JungleButton.sky({
    required String label,
    required VoidCallback? onPressed,
    IconData? icon,
    String? emoji,
    double height = 58,
    double? width,
  }) =>
      JungleButton(
        label: label,
        onPressed: onPressed,
        icon: icon,
        emoji: emoji,
        topColor: AppColors.skyBlueLight,
        bottomColor: AppColors.skyBlue,
        shadowColor: AppColors.skyBlueDark,
        textColor: AppColors.pureWhite,
        height: height,
        width: width,
      );

  @override
  State<JungleButton> createState() => _JungleButtonState();
}

class _JungleButtonState extends State<JungleButton> {
  bool _pressed = false;

  void _handleTap() {
    if (widget.onPressed == null) return;
    context.read<JungleAudioService>().playClick();
    widget.onPressed!();
  }

  @override
  Widget build(BuildContext context) {
    final disabled = widget.onPressed == null;
    final offset = _pressed ? 4.0 : 0.0;
    final effectiveFontSize =
        widget.height < 50 ? math.min(widget.fontSize, 15.5) : widget.fontSize;
    final effectiveTextColor =
        disabled ? AppColors.textDark.withValues(alpha: 0.6) : widget.textColor;

    return GestureDetector(
      onTapDown: disabled ? null : (_) => setState(() => _pressed = true),
      onTapUp: disabled
          ? null
          : (_) {
              setState(() => _pressed = false);
              _handleTap();
            },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 90),
        child: SizedBox(
          width: widget.width,
          height: widget.height + 6,
          child: Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                top: 6,
                bottom: 0,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: disabled
                        ? AppColors.disabledMid
                        : widget.shadowColor,
                    borderRadius: BorderRadius.circular(widget.borderRadius),
                    boxShadow: [
                      BoxShadow(
                        color: (disabled
                                ? AppColors.disabledDark
                                : widget.shadowColor)
                            .withValues(alpha: 0.32),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                ),
              ),
              AnimatedPositioned(
                duration: const Duration(milliseconds: 80),
                left: 0,
                right: 0,
                top: offset,
                bottom: 6 - offset,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: disabled
                          ? const [
                              AppColors.disabledLight,
                              AppColors.disabledMid,
                            ]
                          : [widget.topColor, widget.bottomColor],
                    ),
                    borderRadius: BorderRadius.circular(widget.borderRadius),
                    border: Border.all(
                      color: AppColors.pureWhite.withValues(alpha: 0.45),
                      width: 2,
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: 3,
                        left: 14,
                        right: 14,
                        height: 8,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: AppColors.pureWhite.withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 2),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.center,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                if (widget.emoji != null) ...[
                                  Text(
                                    widget.emoji!,
                                    style: TextStyle(
                                        fontSize: effectiveFontSize + 2),
                                  ),
                                  const SizedBox(width: 6),
                                ] else if (widget.icon != null) ...[
                                  Icon(
                                    widget.icon,
                                    color: effectiveTextColor,
                                    size: effectiveFontSize + 3,
                                  ),
                                  const SizedBox(width: 5),
                                ],
                                Text(
                                  widget.label,
                                  maxLines: 1,
                                  softWrap: false,
                                  style: AppTextStyles.button(
                                    color: effectiveTextColor,
                                    size: effectiveFontSize,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
