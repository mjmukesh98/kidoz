import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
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
import '../rewards/view_model/progress_view_model.dart';
import 'view_model/category_explorer_view_model.dart';

class CategoryExplorerScreen extends StatelessWidget {
  final String topicId;
  const CategoryExplorerScreen({super.key, required this.topicId});

  Color _readableAccent(Color c) {
    if (c == AppColors.sunshineYellow ||
        c == AppColors.amberGold ||
        c == AppColors.marigold) {
      return AppColors.amberGoldDark;
    }
    if (c == AppColors.leafLime || c == AppColors.seafoam) {
      return AppColors.deepForest;
    }
    if (c == AppColors.pastelCyan || c == AppColors.cyanBright) {
      return AppColors.cyanDark;
    }
    return c;
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => CategoryExplorerViewModel(
        ctx.read<JungleAudioService>(),
        ctx.read<ProgressViewModel>(),
        topicId,
      ),
      child: Consumer<CategoryExplorerViewModel>(
        builder: (context, vm, _) {
          final topic = vm.topic;
          final catProgress = (context
                      .watch<ProgressViewModel>()
                      .progress
                      .categoryProgress[topicId] ??
                  0.0)
              .clamp(0.0, 1.0);
          final topicLight = topic.themeColor == AppColors.sunshineYellow ||
              topic.themeColor == AppColors.amberGold;
          final topicFg =
              topicLight ? AppColors.textDark : AppColors.pureWhite;

          return Scaffold(
            body: Stack(
              children: [
                JungleBackground(
                  child: Column(
                    children: [
                      JungleTopBar(
                        title: topic.title,
                        speakHint: topic.subtitle,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: JungleCard(
                          gradient: LinearGradient(
                            colors: [
                              topic.themeColor.withValues(alpha: 0.88),
                              topic.themeColor,
                            ],
                          ),
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 68,
                                    height: 68,
                                    decoration: BoxDecoration(
                                      color: AppColors.pureWhite
                                          .withValues(alpha: 0.94),
                                      shape: BoxShape.circle,
                                      boxShadow: const [
                                        BoxShadow(
                                          color: AppColors.softShadow,
                                          blurRadius: 6,
                                          offset: Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                    child: Center(
                                      child: JungleMascot(
                                        speciesId: topic.mascotId,
                                        size: 58,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(topic.title,
                                            style: AppTextStyles.headline(
                                                color: topicFg)),
                                        Text(
                                          topic.subtitle,
                                          style: AppTextStyles.bodySmall(
                                            color: topicFg.withValues(
                                                alpha: 0.92),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: StarProgressBar(
                                      progress: catProgress,
                                      height: 9,
                                      fillColor: topicLight
                                          ? AppColors.deepForest
                                          : AppColors.sunshineYellow,
                                      trackColor: AppColors.inkBlack
                                          .withValues(alpha: 0.18),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: AppColors.pureWhite,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      '${(catProgress * 100).round()}% ⭐',
                                      style: AppTextStyles.bodySmall(
                                          color: AppColors.deepForest),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            Expanded(
                              child: JungleButton(
                                label: AppStrings.explorerLearnBtn,
                                emoji: '📚',
                                height: 46,
                                topColor: !vm.quizMode
                                    ? AppColors.jungleGreen
                                    : AppColors.disabledMid,
                                bottomColor: !vm.quizMode
                                    ? AppColors.jungleGreenDark
                                    : AppColors.disabledDark,
                                shadowColor: !vm.quizMode
                                    ? AppColors.deepForest
                                    : AppColors.disabledDeep,
                                onPressed: () => vm.setQuizMode(false),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: JungleButton(
                                label: AppStrings.explorerQuizBtn,
                                emoji: '🎯',
                                height: 46,
                                topColor: vm.quizMode
                                    ? AppColors.coralOrange
                                    : AppColors.disabledMid,
                                bottomColor: vm.quizMode
                                    ? AppColors.coralOrangeDark
                                    : AppColors.disabledDark,
                                shadowColor: vm.quizMode
                                    ? AppColors.coralOrangeDark
                                    : AppColors.disabledDeep,
                                onPressed: () => vm.setQuizMode(true),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: vm.quizMode
                            ? _buildQuizView(vm)
                            : ListView.separated(
                                padding:
                                    const EdgeInsets.fromLTRB(16, 4, 16, 24),
                                itemCount: topic.cards.length,
                                separatorBuilder: (_, _) =>
                                    const SizedBox(height: 12),
                                itemBuilder: (_, i) {
                                  final card = topic.cards[i];
                                  final accent = _readableAccent(card.color);
                                  return JungleCard(
                                    borderColor: accent,
                                    shadowColor: accent.withValues(alpha: 0.35),
                                    onTap: () => vm.onCardTap(card),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 70,
                                          height: 70,
                                          decoration: BoxDecoration(
                                            color: accent.withValues(
                                                alpha: 0.14),
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            border: Border.all(
                                              color: accent.withValues(
                                                  alpha: 0.3),
                                              width: 1.5,
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(card.emoji,
                                                style: const TextStyle(
                                                    fontSize: 38)),
                                          ),
                                        ),
                                        const SizedBox(width: 14),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(card.title,
                                                  style: AppTextStyles.headline(
                                                      color: AppColors
                                                          .deepForest)),
                                              Text(card.subtitle,
                                                  style:
                                                      AppTextStyles.bodySmall(
                                                          color: accent)),
                                              const SizedBox(height: 6),
                                              Container(
                                                width: double.infinity,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 10,
                                                        vertical: 6),
                                                decoration: BoxDecoration(
                                                  color: accent.withValues(
                                                      alpha: 0.1),
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                ),
                                                child: Text(
                                                  '💡 ${card.funFact}',
                                                  style:
                                                      AppTextStyles.bodySmall(
                                                          color: AppColors
                                                              .textDark),
                                                ),
                                              ),
                                              const SizedBox(height: 6),
                                              Text(
                                                AppStrings.explorerTapToHear,
                                                style: AppTextStyles.bodySmall(
                                                    color: accent),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Icon(Icons.volume_up_rounded,
                                            color: accent, size: 28),
                                      ],
                                    ),
                                  );
                                },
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

  Widget _buildQuizView(CategoryExplorerViewModel vm) {
    final q = vm.currentQuestion;
    final picked = vm.selectedOptionIndex;
    final isPickedCorrect = picked == q.correctIndex;
    final borderAccent = _readableAccent(vm.topic.themeColor);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),
      children: [
        JungleCard(
          backgroundColor: AppColors.pureWhite,
          borderColor: borderAccent,
          padding: const EdgeInsets.all(20),
          onTap: vm.speakQuestionPrompt,
          child: Column(
            children: [
              Text(q.emojiHint, style: const TextStyle(fontSize: 48)),
              const SizedBox(height: 10),
              Text(
                q.prompt,
                textAlign: TextAlign.center,
                style: AppTextStyles.headline(color: AppColors.deepForest),
              ),
            ],
          ),
        ),
        if (picked != null) ...[
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color:
                  isPickedCorrect ? AppColors.mintSuccess : AppColors.errorTint,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              isPickedCorrect
                  ? AppStrings.explorerQuizCorrect
                  : AppStrings.explorerQuizRetry,
              textAlign: TextAlign.center,
              style: AppTextStyles.title(color: AppColors.deepForest),
            ),
          ),
        ],
        const SizedBox(height: 16),
        ...List.generate(q.options.length, (i) {
          final isThisPicked = picked == i;
          final isRight = i == q.correctIndex;
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: JungleButton(
              width: double.infinity,
              label: q.options[i],
              topColor: isThisPicked
                  ? (isRight ? AppColors.jungleGreen : AppColors.coralOrange)
                  : AppColors.skyBlueLight,
              bottomColor: isThisPicked
                  ? (isRight
                      ? AppColors.jungleGreenDark
                      : AppColors.coralOrangeDark)
                  : AppColors.skyBlueDark,
              shadowColor: isThisPicked
                  ? (isRight ? AppColors.deepForest : AppColors.burntOrange)
                  : AppColors.skyBlueDeep,
              onPressed: () => vm.answerQuiz(i),
            ),
          );
        }),
      ],
    );
  }
}
