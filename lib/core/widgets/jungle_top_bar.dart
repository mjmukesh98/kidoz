import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../data/services/audio_service.dart';
import '../../features/rewards/view_model/progress_view_model.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class JungleTopBar extends StatefulWidget {
  final String title;
  final String? speakHint;
  final List<Widget>? actions;
  final VoidCallback? onBack;

  const JungleTopBar({
    super.key,
    required this.title,
    this.speakHint,
    this.actions,
    this.onBack,
  });

  @override
  State<JungleTopBar> createState() => _JungleTopBarState();
}

class _JungleTopBarState extends State<JungleTopBar> {
  JungleAudioService? _audio;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _audio = context.read<JungleAudioService>();
  }

  @override
  void dispose() {
    _audio?.clearScreenAudio();
    super.dispose();
  }

  void _handleExit() {
    _audio?.clearScreenAudio();
    _audio?.playClick();
    if (widget.onBack != null) {
      widget.onBack!();
    } else if (context.canPop()) {
      context.pop();
    } else {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final stars =
        context.select<ProgressViewModel, int>((vm) => vm.progress.stars);

    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) {
          _audio?.clearScreenAudio();
        }
      },
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
          child: Row(
            children: [
              _Round3DIconButton(
                icon: Icons.arrow_back_rounded,
                color: AppColors.coralOrange,
                shadowColor: AppColors.coralOrangeDark,
                onTap: _handleExit,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style:
                      AppTextStyles.displayMedium(color: AppColors.deepForest),
                ),
              ),
              if (widget.speakHint != null) ...[
                _Round3DIconButton(
                  icon: Icons.volume_up_rounded,
                  color: AppColors.skyBlue,
                  shadowColor: AppColors.skyBlueDark,
                  onTap: () {
                    final audio = context.read<JungleAudioService>();
                    audio.playClick();
                    audio.speak(widget.speakHint!);
                  },
                ),
                const SizedBox(width: 8),
              ],
              ...?widget.actions,
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  gradient: AppColors.sunGradient,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.pureWhite, width: 2),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.sunshineYellowDark,
                      offset: Offset(0, 3),
                      blurRadius: 0,
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('⭐', style: TextStyle(fontSize: 16)),
                    const SizedBox(width: 5),
                    Text(
                      '$stars',
                      style: AppTextStyles.title(color: AppColors.textDark),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Round3DIconButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final Color shadowColor;
  final VoidCallback onTap;

  const _Round3DIconButton({
    required this.icon,
    required this.color,
    required this.shadowColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.pureWhite, width: 2.2),
          boxShadow: [
            BoxShadow(
              color: shadowColor,
              offset: const Offset(0, 4),
              blurRadius: 0,
            ),
          ],
        ),
        child: Icon(icon, color: AppColors.pureWhite, size: 24),
      ),
    );
  }
}
