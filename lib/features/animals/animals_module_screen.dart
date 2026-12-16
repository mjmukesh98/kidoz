import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/confetti_overlay.dart';
import '../../core/widgets/jungle_background.dart';
import '../../core/widgets/jungle_button.dart';
import '../../core/widgets/jungle_card.dart';
import '../../core/widgets/jungle_top_bar.dart';
import '../../core/widgets/star_progress_bar.dart';
import '../../data/models/animal_item.dart';
import '../../data/services/audio_service.dart';
import '../rewards/view_model/progress_view_model.dart';
import 'view_model/animals_view_model.dart';

class AnimalsModuleScreen extends StatelessWidget {
  final String? initialGroup;
  const AnimalsModuleScreen({super.key, this.initialGroup});

  Color _readableAccent(Color c) {
    if (c == AppColors.sunshineYellow ||
        c == AppColors.amberGold ||
        c == AppColors.marigold) {
      return AppColors.amberGoldDark;
    }
    if (c == AppColors.pastelCyan || c == AppColors.cyanBright) {
      return AppColors.cyanDark;
    }
    if (c == AppColors.leafLime || c == AppColors.seafoam) {
      return AppColors.deepForest;
    }
    return c;
  }

  bool _isLightColor(Color c) =>
      c == AppColors.sunshineYellow ||
      c == AppColors.pastelCyan ||
      c == AppColors.leafLime ||
      c == AppColors.seafoam;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => AnimalsViewModel(
        ctx.read<JungleAudioService>(),
        ctx.read<ProgressViewModel>(),
        initialGroup: initialGroup,
      ),
      child: Consumer<AnimalsViewModel>(
        builder: (context, vm, _) {
          final filtered = vm.filteredAnimals;
          final catKey = initialGroup == 'birds' ? 'birds' : 'animals';
          final catProgress = (context
                      .watch<ProgressViewModel>()
                      .progress
                      .categoryProgress[catKey] ??
                  0.0)
              .clamp(0.0, 1.0);

          return Scaffold(
            body: Stack(
              children: [
                JungleBackground(
                  child: Column(
                    children: [
                      const JungleTopBar(
                        title: AppStrings.animalsTitle,
                        speakHint: AppStrings.animalsVoiceHint,
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: StarProgressBar(
                                progress: catProgress,
                                height: 10,
                                fillColor: AppColors.jungleGreen,
                                trackColor:
                                    AppColors.pureWhite.withValues(alpha: 0.7),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppColors.pureWhite,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                '${(catProgress * 100).round()}% ⭐',
                                style: AppTextStyles.bodySmall(
                                    color: AppColors.deepForest),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            Expanded(
                              child: JungleButton(
                                label: AppStrings.animalsExploreBtn,
                                emoji: '🐾',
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
                                label: AppStrings.animalsQuizBtn,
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
                      if (!vm.quizMode) ...[
                        SizedBox(
                          height: 44,
                          child: ListView(
                            scrollDirection: Axis.horizontal,
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16),
                            children: [
                              ChoiceChip(
                                label: const Text(AppStrings.animalsAllChip),
                                selected: vm.selectedGroup == null,
                                selectedColor: AppColors.sunshineYellow,
                                onSelected: (_) => vm.setGroup(null),
                              ),
                              const SizedBox(width: 8),
                              ...AnimalGroup.values.map((g) {
                                final active = vm.selectedGroup == g;
                                return Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: ChoiceChip(
                                    label: Text('${g.emoji} ${g.label}'),
                                    selected: active,
                                    selectedColor: AppColors.sunshineYellow,
                                    onSelected: (_) => vm.setGroup(g),
                                  ),
                                );
                              }),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        Expanded(
                          child: ListView.separated(
                            padding: const EdgeInsets.fromLTRB(16, 2, 16, 24),
                            itemCount: filtered.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 12),
                            itemBuilder: (_, i) {
                              final animal = filtered[i];
                              final accent = _readableAccent(animal.accentColor);
                              final lightBadge =
                                  _isLightColor(animal.accentColor);

                              return JungleCard(
                                borderColor: accent,
                                shadowColor: accent.withValues(alpha: 0.35),
                                onTap: () => vm.onAnimalTap(animal),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 76,
                                      height: 76,
                                      decoration: BoxDecoration(
                                        color: accent.withValues(alpha: 0.14),
                                        borderRadius: BorderRadius.circular(22),
                                        border: Border.all(
                                          color: accent.withValues(alpha: 0.3),
                                          width: 1.5,
                                        ),
                                      ),
                                      child: Center(
                                        child: Text(animal.emoji,
                                            style:
                                                const TextStyle(fontSize: 44)),
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Flexible(
                                                child: Text(
                                                  animal.name,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: AppTextStyles.headline(
                                                      color: AppColors
                                                          .deepForest),
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Flexible(
                                                child: Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      horizontal: 8,
                                                      vertical: 2),
                                                  decoration: BoxDecoration(
                                                    color: animal.accentColor,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                  ),
                                                  child: Text(
                                                    animal.soundText,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style:
                                                        AppTextStyles.bodySmall(
                                                      color: lightBadge
                                                          ? AppColors.textDark
                                                          : AppColors.pureWhite,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Text(
                                            '📍 ${animal.habitat} • ${animal.group.label}',
                                            style: AppTextStyles.bodySmall(
                                                color: AppColors.textMuted),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            animal.funFact,
                                            style: AppTextStyles.bodySmall(
                                                color: AppColors.textDark),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            AppStrings.explorerTapToHear,
                                            style: AppTextStyles.bodySmall(
                                                color: accent),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Icon(Icons.volume_up_rounded,
                                        color: accent, size: 28),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ] else ...[
                        Expanded(
                          child: ListView(
                            padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),
                            children: [
                              JungleCard(
                                gradient: AppColors.sunGradient,
                                padding: const EdgeInsets.all(20),
                                onTap: vm.speakQuizPrompt,
                                child: Column(
                                  children: [
                                    Text(
                                      AppStrings.animalsSoundPrompt,
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.title(
                                          color: AppColors.deepForest),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      '"${vm.quizTarget.soundText}"',
                                      textAlign: TextAlign.center,
                                      style: AppTextStyles.displayMedium(
                                          color: AppColors.deepForest),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      'Lives in: ${vm.quizTarget.habitat}',
                                      style: AppTextStyles.bodySmall(
                                          color: AppColors.textDark),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 18),
                              ...vm.quizOptions.map((opt) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: JungleCard(
                                    onTap: () => vm.answerQuiz(opt),
                                    child: Row(
                                      children: [
                                        Text(opt.emoji,
                                            style:
                                                const TextStyle(fontSize: 42)),
                                        const SizedBox(width: 16),
                                        Expanded(
                                          child: Text(
                                            opt.name,
                                            style: AppTextStyles.headline(
                                                color: AppColors.deepForest),
                                          ),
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
}
