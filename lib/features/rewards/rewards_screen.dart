import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/learning_content_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/confetti_overlay.dart';
import '../../core/widgets/jungle_background.dart';
import '../../core/widgets/jungle_button.dart';
import '../../core/widgets/jungle_card.dart';
import '../../core/widgets/jungle_mascot.dart';
import '../../core/widgets/jungle_top_bar.dart';
import '../../core/widgets/star_progress_bar.dart';
import '../../data/services/audio_service.dart';
import 'view_model/progress_view_model.dart';
import 'view_model/rewards_view_model.dart';

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _chestController;

  @override
  void initState() {
    super.initState();
    _chestController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
  }

  @override
  void dispose() {
    _chestController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressViewModel>().progress;

    return ChangeNotifierProvider(
      create: (ctx) => RewardsViewModel(
        ctx.read<JungleAudioService>(),
        ctx.read<ProgressViewModel>(),
      ),
      child: Consumer<RewardsViewModel>(
        builder: (_, vm, _) => Scaffold(
          body: Stack(
            children: [
              JungleBackground(
                skyColors: AppColors.rewardsSky,
                child: Column(
                  children: [
                    const JungleTopBar(
                      title: AppStrings.rewardsTitle,
                      speakHint: AppStrings.rewardsVoiceHint,
                    ),
                    Expanded(
                      child: ListView(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                        children: [
                          JungleCard(
                            gradient: AppColors.emeraldGradient,
                            shadowColor: AppColors.deepForest,
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: _StatBubble(
                                          emoji: '⭐',
                                          value: '${progress.stars}',
                                          label: AppStrings.rewardsStarsLabel),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: _StatBubble(
                                          emoji: '💎',
                                          value: '${progress.diamonds}',
                                          label:
                                              AppStrings.rewardsDiamondsLabel),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: _StatBubble(
                                          emoji: '🔥',
                                          value: '${progress.streakDays}d',
                                          label: AppStrings.rewardsStreakLabel),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 14),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        AppStrings.explorerLevelTitle(
                                            progress.explorerLevel),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTextStyles.title(
                                            color: AppColors.pureWhite),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Flexible(
                                      child: Text(
                                        AppStrings.starsToNextLevel(
                                            25 - (progress.stars % 25)),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTextStyles.bodySmall(
                                            color: AppColors.sunshineYellow),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                StarProgressBar(
                                  progress: progress.levelProgress,
                                  fillColor: AppColors.sunshineYellow,
                                  trackColor:
                                      AppColors.inkBlack.withValues(alpha: 0.2),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),

                          // Animated Treasure Chest
                          JungleCard(
                            gradient: AppColors.sunGradient,
                            shadowColor: AppColors.sunshineYellowDark,
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              children: [
                                AnimatedBuilder(
                                  animation: _chestController,
                                  builder: (_, _) {
                                    final angle = _chestController.isAnimating
                                        ? math.sin(_chestController.value *
                                                math.pi *
                                                6) *
                                            0.12
                                        : 0.0;
                                    return Transform.rotate(
                                      angle: angle,
                                      child: Text(
                                        vm.chestOpen ? '🎁✨' : '🧰',
                                        style: const TextStyle(fontSize: 64),
                                      ),
                                    );
                                  },
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  vm.chestOpen
                                      ? AppStrings.chestOpenedTitle
                                      : AppStrings.chestClosedTitle,
                                  style: AppTextStyles.headline(
                                      color: AppColors.deepForest),
                                ),
                                Text(
                                  AppStrings.chestsOpenedCount(
                                      progress.chestsOpened),
                                  style: AppTextStyles.bodySmall(
                                      color: AppColors.textDark),
                                ),
                                const SizedBox(height: 12),
                                JungleButton.coral(
                                  width: double.infinity,
                                  label: AppStrings.openChestBtn,
                                  emoji: '🗝️',
                                  onPressed: () {
                                    _chestController.forward(from: 0);
                                    vm.openChest();
                                  },
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),

                          // Daily Reward
                          JungleCard(
                            backgroundColor: AppColors.pureWhite,
                            borderColor: AppColors.skyBlue,
                            child: Row(
                              children: [
                                const Text('📅',
                                    style: TextStyle(fontSize: 38)),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(AppStrings.dailyBonusTitle,
                                          style: AppTextStyles.title()),
                                      Text(AppStrings.dailyBonusSub,
                                          style: AppTextStyles.bodySmall()),
                                    ],
                                  ),
                                ),
                                JungleButton(
                                  width: 118,
                                  label: progress.dailyRewardClaimed
                                      ? AppStrings.claimedBtn
                                      : AppStrings.claimBtn,
                                  height: 46,
                                  onPressed: progress.dailyRewardClaimed
                                      ? null
                                      : vm.claimDailyReward,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),

                          Text(AppStrings.companionsHeading,
                              style: AppTextStyles.displayMedium(
                                  color: AppColors.deepForest)),
                          const SizedBox(height: 10),
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: LearningContentData.companions.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 12,
                              crossAxisSpacing: 12,
                              childAspectRatio: 0.82,
                            ),
                            itemBuilder: (_, i) {
                              final comp = LearningContentData.companions[i];
                              final unlocked =
                                  progress.stars >= comp.unlockStars;
                              final accentColor =
                                  comp.color == AppColors.sunshineYellow ||
                                          comp.color == AppColors.amberGold
                                      ? AppColors.amberGoldDark
                                      : comp.color;

                              return JungleCard(
                                backgroundColor: unlocked
                                    ? AppColors.pureWhite
                                    : AppColors.disabledLight,
                                borderColor: unlocked
                                    ? accentColor
                                    : AppColors.disabledMid,
                                onTap: () {
                                  if (unlocked) {
                                    vm.speakCompanionQuote(
                                        comp.name, comp.funQuote);
                                  } else {
                                    vm.playLockedFeedback();
                                  }
                                },
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Opacity(
                                      opacity: unlocked ? 1.0 : 0.4,
                                      child: JungleMascot(
                                        speciesId: comp.id,
                                        size: 70,
                                        animate: unlocked,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      comp.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.title(),
                                    ),
                                    Text(
                                      unlocked
                                          ? comp.role
                                          : '🔒 ${comp.unlockStars} ⭐',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.bodySmall(
                                        color: unlocked
                                            ? accentColor
                                            : AppColors.textMuted,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 20),

                          Text(AppStrings.badgesHeading,
                              style: AppTextStyles.displayMedium(
                                  color: AppColors.deepForest)),
                          const SizedBox(height: 10),
                          ...LearningContentData.rewardBadges.map((b) {
                            final earned = progress.stars >= b.requiredStars;
                            final badgeBorder =
                                b.color == AppColors.sunshineYellow ||
                                        b.color == AppColors.amberGold
                                    ? AppColors.amberGoldDark
                                    : b.color;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: JungleCard(
                                backgroundColor: earned
                                    ? AppColors.pureWhite
                                    : AppColors.pureWhite
                                        .withValues(alpha: 0.65),
                                borderColor: earned
                                    ? badgeBorder
                                    : AppColors.disabledLight,
                                child: Row(
                                  children: [
                                    Opacity(
                                      opacity: earned ? 1.0 : 0.35,
                                      child: Text(b.emoji,
                                          style: const TextStyle(fontSize: 38)),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(b.title,
                                              style: AppTextStyles.title(
                                                  color: AppColors.deepForest)),
                                          Text(b.description,
                                              style: AppTextStyles.bodySmall()),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      earned ? '✅' : '${b.requiredStars} ⭐',
                                      style: AppTextStyles.title(
                                          color: earned
                                              ? AppColors.jungleGreen
                                              : AppColors.textMuted),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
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

class _StatBubble extends StatelessWidget {
  final String emoji;
  final String value;
  final String label;

  const _StatBubble({
    required this.emoji,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.pureWhite.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(18),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          children: [
            Text('$emoji $value',
                style: AppTextStyles.headline(color: AppColors.pureWhite)),
            Text(label,
                style: AppTextStyles.bodySmall(
                    color: AppColors.pureWhite.withValues(alpha: 0.9))),
          ],
        ),
      ),
    );
  }
}
