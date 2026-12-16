import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/learning_content_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/responsive_utils.dart';
import '../../core/widgets/jungle_app_logo.dart';
import '../../core/widgets/jungle_background.dart';
import '../../core/widgets/jungle_button.dart';
import '../../core/widgets/jungle_card.dart';
import '../../core/widgets/jungle_mascot.dart';
import '../../core/widgets/star_progress_bar.dart';
import '../../data/services/audio_service.dart';
import '../profiles/view_model/profiles_view_model.dart';
import '../rewards/view_model/progress_view_model.dart';
import '../settings/view_model/settings_view_model.dart';
import 'view_model/home_view_model.dart';

class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  final ScrollController _scrollController = ScrollController();
  late final HomeViewModel _homeVm;

  @override
  void initState() {
    super.initState();
    _homeVm = HomeViewModel();
    _scrollController.addListener(() {
      _homeVm.updateScrollOffset(_scrollController.offset);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _homeVm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<ProfilesViewModel>().profile;
    final progress = context.watch<ProgressViewModel>().progress;
    final settingsVm = context.watch<SettingsViewModel>();
    final isHindi = settingsVm.isHindiMode;
    final pad = ResponsiveUtils.horizontalPadding(context);
    final cols = ResponsiveUtils.gridColumns(context, mobile: 2, tablet: 3);

    return ChangeNotifierProvider.value(
      value: _homeVm,
      child: Scaffold(
        body: Consumer<HomeViewModel>(
          builder: (_, homeVm, _) => JungleBackground(
            scrollOffset: homeVm.scrollOffset,
            child: SafeArea(
              child: CustomScrollView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(pad, 12, pad, 6),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              context.read<JungleAudioService>().playClick();
                              context.push('/profiles');
                            },
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: AppColors.pureWhite,
                                shape: BoxShape.circle,
                                border: Border.all(
                                    color: AppColors.jungleGreen, width: 2.5),
                                boxShadow: const [
                                  BoxShadow(
                                    color: AppColors.softShadow,
                                    blurRadius: 8,
                                    offset: Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: JungleMascot(
                                speciesId: profile.avatarId,
                                size: 46,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  profile.name,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.title(
                                      color: AppColors.deepForest),
                                ),
                                Text(
                                  'Lv.${progress.explorerLevel} • 🔥 ${progress.streakDays}d',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.bodySmall(
                                      color: AppColors.textMuted),
                                ),
                              ],
                            ),
                          ),
                          _CurrencyPill(
                            emoji: '⭐',
                            value: '${progress.stars}',
                            bg: AppColors.sunshineYellow,
                            border: AppColors.sunshineYellowDark,
                            onTap: () => context.push('/rewards'),
                          ),
                          const SizedBox(width: 6),
                          _CurrencyPill(
                            emoji: '💎',
                            value: '${progress.diamonds}',
                            bg: AppColors.skyBlue,
                            border: AppColors.skyBlueDark,
                            textColor: AppColors.pureWhite,
                            onTap: () => context.push('/rewards'),
                          ),
                          const SizedBox(width: 6),
                          _IconChip(
                            icon: Icons.settings_rounded,
                            onTap: () => context.push('/settings'),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Hero Welcome Banner
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(pad, 10, pad, 12),
                      child: JungleCard(
                        gradient: AppColors.emeraldGradient,
                        borderColor: AppColors.pureWhite,
                        shadowColor: AppColors.deepForest,
                        padding: const EdgeInsets.all(18),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Wrap(
                                        spacing: 8,
                                        runSpacing: 6,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        children: [
                                          const JungleAppLogo(
                                            size: 30,
                                            animate: false,
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: AppColors.sunshineYellow,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              AppStrings.homeHeroBadge,
                                              style: AppTextStyles.bodySmall(
                                                  color: AppColors.deepForest),
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: settingsVm.toggleHindiQuick,
                                            child: AnimatedContainer(
                                              duration: const Duration(
                                                  milliseconds: 220),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 4),
                                              decoration: BoxDecoration(
                                                color: settingsVm.isHindiMode
                                                    ? AppColors.marigold
                                                    : AppColors.pureWhite,
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                border: Border.all(
                                                  color: AppColors.deepForest
                                                      .withValues(alpha: 0.25),
                                                  width: 1.5,
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  const Icon(
                                                    Icons.volume_up_rounded,
                                                    size: 15,
                                                    color: AppColors.deepForest,
                                                  ),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    settingsVm.isHindiMode
                                                        ? AppStrings
                                                            .voiceToggleHi
                                                        : AppStrings
                                                            .voiceToggleEn,
                                                    style:
                                                        AppTextStyles.bodySmall(
                                                      color:
                                                          AppColors.deepForest,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        AppStrings.tr(
                                          isHindi,
                                          AppStrings.homeWelcome,
                                          AppStrings.homeWelcomeHi,
                                        ),
                                        style: AppTextStyles.displayMedium(
                                            color: AppColors.pureWhite),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        isHindi
                                            ? AppStrings.homeReadyPromptHi(
                                                profile.name)
                                            : AppStrings.homeReadyPrompt(
                                                profile.name),
                                        style: AppTextStyles.body(
                                          color: AppColors.pureWhite
                                              .withValues(alpha: 0.92),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  children: [
                                    Hero(
                                      tag: 'leo_mascot_hero',
                                      child: JungleMascot(
                                        speciesId: profile.avatarId,
                                        size: 92,
                                        onTap: () {
                                          final audio = context
                                              .read<JungleAudioService>();
                                          if (isHindi) {
                                            audio.speakHindi(
                                                'नमस्ते ${profile.name}! चलो आज कुछ नया और मज़ेदार सीखते हैं!');
                                          } else {
                                            audio.speak(
                                                AppStrings.mascotGreetingSpeech(
                                                    profile.name));
                                          }
                                        },
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: AppColors.pureWhite
                                            .withValues(alpha: 0.92),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        isHindi ? '🗣️ सुनो!' : '🗣️ Tap me!',
                                        style: AppTextStyles.bodySmall(
                                            color: AppColors.deepForest),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color:
                                    AppColors.pureWhite.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Flexible(
                                        child: Text(
                                          AppStrings.tr(
                                            isHindi,
                                            AppStrings.dailyGoalTitle,
                                            AppStrings.dailyGoalTitleHi,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: AppTextStyles.title(
                                              color: AppColors.pureWhite),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Flexible(
                                        child: Text(
                                          isHindi
                                              ? AppStrings.dailyGoalCounterHi(
                                                  progress.dailyLessonsCompleted,
                                                  progress.dailyGoalTarget,
                                                )
                                              : AppStrings.dailyGoalCounter(
                                                  progress.dailyLessonsCompleted,
                                                  progress.dailyGoalTarget,
                                                ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: AppTextStyles.body(
                                              color: AppColors.sunshineYellow),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  StarProgressBar(
                                    progress: progress.dailyGoalProgress,
                                    fillColor: AppColors.sunshineYellow,
                                    trackColor: AppColors.inkBlack
                                        .withValues(alpha: 0.2),
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: List.generate(
                                      progress.dailyGoalTarget,
                                      (i) {
                                        final done =
                                            i < progress.dailyLessonsCompleted;
                                        return Expanded(
                                          child: Container(
                                            margin: const EdgeInsets.symmetric(
                                                horizontal: 3),
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 3),
                                            decoration: BoxDecoration(
                                              color: done
                                                  ? AppColors.sunshineYellow
                                                  : AppColors.pureWhite
                                                      .withValues(alpha: 0.2),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Center(
                                              child: Text(
                                                done ? '⭐' : '${i + 1}',
                                                style: AppTextStyles.bodySmall(
                                                  color: done
                                                      ? AppColors.deepForest
                                                      : AppColors.pureWhite,
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Builder(builder: (_) {
                                    final totalCats = LearningContentData
                                        .homeCategories.length;
                                    final overallPct = progress
                                        .overallCategoryProgress(totalCats);
                                    final overallRound =
                                        (overallPct * 100).round();
                                    return Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Flexible(
                                              child: Text(
                                                AppStrings.tr(
                                                  isHindi,
                                                  AppStrings
                                                      .overallProgressLabel,
                                                  AppStrings
                                                      .overallProgressLabelHi,
                                                ),
                                                overflow: TextOverflow.ellipsis,
                                                style: AppTextStyles.bodySmall(
                                                  color: AppColors.pureWhite,
                                                ),
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Flexible(
                                              child: Text(
                                                isHindi
                                                    ? AppStrings
                                                        .worldsMasteredSummaryHi(
                                                        progress
                                                            .startedCategoriesCount,
                                                        totalCats,
                                                        overallRound,
                                                      )
                                                    : AppStrings
                                                        .worldsMasteredSummary(
                                                        progress
                                                            .startedCategoriesCount,
                                                        totalCats,
                                                        overallRound,
                                                      ),
                                                overflow: TextOverflow.ellipsis,
                                                style: AppTextStyles.bodySmall(
                                                  color:
                                                      AppColors.sunshineYellow,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 6),
                                        StarProgressBar(
                                          progress: overallPct,
                                          height: 10,
                                          fillColor: AppColors.mintSuccess,
                                          trackColor: AppColors.inkBlack
                                              .withValues(alpha: 0.2),
                                        ),
                                      ],
                                    );
                                  }),
                                ],
                              ),
                            ),
                            const SizedBox(height: 14),
                            Builder(builder: (_) {
                              final localizedTitle =
                                  AppStrings.localizedVisitedTitle(
                                progress.lastVisitedRoute,
                                progress.lastVisitedTitle,
                                isHindi,
                              );
                              return JungleButton.sun(
                                width: double.infinity,
                                label: isHindi
                                    ? AppStrings.continueLearningLabelHi(
                                        localizedTitle)
                                    : AppStrings.continueLearningLabel(
                                        localizedTitle),
                                emoji: '▶️',
                                onPressed: () {
                                  context.push(progress.lastVisitedRoute);
                                },
                              );
                            }),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Adventure Map + Quick Actions + Daily Challenge
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(pad, 4, pad, 12),
                      child: Column(
                        children: [
                          JungleCard(
                            gradient: AppColors.oceanGradient,
                            shadowColor: AppColors.skyBlueDark,
                            onTap: () {
                              context.read<ProgressViewModel>().recordLastVisited(
                                    '/adventure-map',
                                    AppStrings.adventureMapTitle,
                                  );
                              context.push('/adventure-map');
                            },
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                Container(
                                  width: 66,
                                  height: 66,
                                  decoration: BoxDecoration(
                                    color: AppColors.pureWhite
                                        .withValues(alpha: 0.94),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: const Center(
                                    child: Text('🗺️',
                                        style: TextStyle(fontSize: 38)),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        AppStrings.tr(
                                          isHindi,
                                          AppStrings.adventureMapTitle,
                                          AppStrings.adventureMapTitleHi,
                                        ),
                                        style: AppTextStyles.headline(
                                            color: AppColors.pureWhite),
                                      ),
                                      Text(
                                        isHindi
                                            ? AppStrings.adventureMapSubtitleHi(
                                                progress.unlockedZoneIds.length,
                                                LearningContentData
                                                    .adventureZones.length,
                                              )
                                            : AppStrings.adventureMapSubtitle(
                                                progress.unlockedZoneIds.length,
                                                LearningContentData
                                                    .adventureZones.length,
                                              ),
                                        style: AppTextStyles.bodySmall(
                                          color: AppColors.pureWhite
                                              .withValues(alpha: 0.92),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(Icons.play_circle_fill_rounded,
                                    color: AppColors.sunshineYellow, size: 42),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Expanded(
                                  child: JungleCard(
                                    gradient: AppColors.coralGradient,
                                    shadowColor: AppColors.coralOrangeDark,
                                    onTap: () {
                                      context
                                          .read<ProgressViewModel>()
                                          .recordLastVisited(
                                            '/mini-games',
                                            AppStrings.miniGamesTitle,
                                          );
                                      context.push('/mini-games');
                                    },
                                    padding: const EdgeInsets.all(14),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          width: 48,
                                          height: 48,
                                          decoration: BoxDecoration(
                                            color: AppColors.pureWhite
                                                .withValues(alpha: 0.94),
                                            borderRadius:
                                                BorderRadius.circular(14),
                                          ),
                                          child: const Center(
                                            child: Text('🎮',
                                                style: TextStyle(fontSize: 28)),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                            AppStrings.tr(
                                              isHindi,
                                              AppStrings.miniGamesTitle,
                                              AppStrings.miniGamesTitleHi,
                                            ),
                                            style: AppTextStyles.title(
                                                color: AppColors.pureWhite)),
                                        Text(
                                            AppStrings.tr(
                                              isHindi,
                                              AppStrings.miniGamesSubtitle,
                                              AppStrings.miniGamesSubtitleHi,
                                            ),
                                            style: AppTextStyles.bodySmall(
                                                color: AppColors.pureWhite
                                                    .withValues(alpha: 0.92))),
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: JungleCard(
                                    gradient: AppColors.purpleCardGradient,
                                    shadowColor: AppColors.indigoDark,
                                    onTap: () => context.push('/rewards'),
                                    padding: const EdgeInsets.all(14),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          width: 48,
                                          height: 48,
                                          decoration: BoxDecoration(
                                            color: AppColors.pureWhite
                                                .withValues(alpha: 0.94),
                                            borderRadius:
                                                BorderRadius.circular(14),
                                          ),
                                          child: const Center(
                                            child: Text('🏆',
                                                style: TextStyle(fontSize: 28)),
                                          ),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                            AppStrings.tr(
                                              isHindi,
                                              AppStrings.rewardsChestTitle,
                                              AppStrings.rewardsChestTitleHi,
                                            ),
                                            style: AppTextStyles.title(
                                                color: AppColors.pureWhite)),
                                        Text(
                                          isHindi
                                              ? AppStrings.rewardsBadgesCountHi(
                                                  progress
                                                      .unlockedBadges.length)
                                              : AppStrings.rewardsBadgesCount(
                                                  progress
                                                      .unlockedBadges.length),
                                          style: AppTextStyles.bodySmall(
                                            color: AppColors.pureWhite
                                                .withValues(alpha: 0.92),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          JungleCard(
                            gradient: AppColors.hindiGradient,
                            shadowColor: AppColors.burntOrange,
                            onTap: () {
                              context
                                  .read<ProgressViewModel>()
                                  .recordLastVisited('/hindi', 'Hindi (हिन्दी)');
                              context.push('/hindi');
                            },
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 14),
                            child: Row(
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    color: AppColors.pureWhite
                                        .withValues(alpha: 0.94),
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  child: const Center(
                                    child: Text('🪔',
                                        style: TextStyle(fontSize: 32)),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        AppStrings.hindiFeaturedTitle,
                                        style: AppTextStyles.title(
                                            color: AppColors.pureWhite),
                                      ),
                                      Text(
                                        AppStrings.hindiFeaturedSubtitle,
                                        style: AppTextStyles.bodySmall(
                                          color: AppColors.pureWhite
                                              .withValues(alpha: 0.92),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: AppColors.pureWhite,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.volume_up_rounded,
                                          size: 16,
                                          color: AppColors.coralOrangeDark),
                                      const SizedBox(width: 4),
                                      Text(
                                        'अ–ज्ञ',
                                        style: AppTextStyles.bodySmall(
                                            color: AppColors.coralOrangeDark),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          JungleCard(
                            backgroundColor: AppColors.warmCream,
                            borderColor: AppColors.sunshineYellow,
                            shadowColor: AppColors.sunshineYellowDark,
                            onTap: () =>
                                context.push('/mini-games/play/count_fruits'),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 14),
                            child: Row(
                              children: [
                                const Text('⚡',
                                    style: TextStyle(fontSize: 32)),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        AppStrings.tr(
                                          isHindi,
                                          AppStrings.dailyChallengeTitle,
                                          AppStrings.dailyChallengeTitleHi,
                                        ),
                                        style: AppTextStyles.title(
                                            color: AppColors.deepForest),
                                      ),
                                      Text(
                                        AppStrings.tr(
                                          isHindi,
                                          AppStrings.dailyChallengeSubtitle,
                                          AppStrings.dailyChallengeSubtitleHi,
                                        ),
                                        style: AppTextStyles.bodySmall(),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: AppColors.jungleGreen,
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: Text(AppStrings.playLabel,
                                      style: AppTextStyles.bodySmall(
                                          color: AppColors.pureWhite)),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // 18 Learning Worlds Header
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(pad, 8, pad, 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              AppStrings.tr(
                                isHindi,
                                AppStrings.learningWorldsTitle,
                                AppStrings.learningWorldsTitleHi,
                              ),
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.displayMedium(
                                  color: AppColors.deepForest),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              AppStrings.tr(
                                isHindi,
                                AppStrings.learningWorldsCount,
                                AppStrings.learningWorldsCountHi,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.bodySmall(
                                  color: AppColors.deepForest),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // 18 Categories Grid
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(pad, 0, pad, 18),
                    sliver: SliverGrid(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: cols,
                        mainAxisSpacing: 14,
                        crossAxisSpacing: 14,
                        childAspectRatio:
                            ResponsiveUtils.isTablet(context) ? 0.90 : 0.80,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final cat = LearningContentData.homeCategories[index];
                          final pct = (progress.categoryProgress[cat.id] ?? 0.0)
                              .clamp(0.0, 1.0);
                          final lightCard =
                              cat.startColor == AppColors.sunshineYellow;
                          final title = AppStrings.categoryTitle(
                              cat.id, cat.title, isHindi);
                          final subtitle = AppStrings.categorySubtitle(
                              cat.id, cat.subtitle, isHindi);

                          return JungleCard(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [cat.startColor, cat.endColor],
                            ),
                            shadowColor: cat.shadowColor,
                            padding: const EdgeInsets.all(14),
                            onTap: () {
                              context
                                  .read<ProgressViewModel>()
                                  .recordLastVisited(cat.route, title);
                              context.push(cat.route);
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      width: 48,
                                      height: 48,
                                      decoration: BoxDecoration(
                                        color: AppColors.pureWhite
                                            .withValues(alpha: 0.94),
                                        borderRadius: BorderRadius.circular(15),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: AppColors.softShadow,
                                            blurRadius: 6,
                                            offset: Offset(0, 3),
                                          ),
                                        ],
                                      ),
                                      child: Center(
                                        child: Text(cat.emoji,
                                            style:
                                                const TextStyle(fontSize: 27)),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Flexible(
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: AppColors.pureWhite
                                              .withValues(alpha: 0.94),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          cat.badgeText,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: AppTextStyles.bodySmall(
                                              color: cat.shadowColor),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                Text(
                                  title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.title(
                                    color: lightCard
                                        ? AppColors.textDark
                                        : AppColors.pureWhite,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  subtitle,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.bodySmall(
                                    color: lightCard
                                        ? AppColors.textDark
                                        : AppColors.pureWhite
                                            .withValues(alpha: 0.92),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Expanded(
                                      child: StarProgressBar(
                                        progress: pct,
                                        height: 9,
                                        fillColor: lightCard
                                            ? AppColors.deepForest
                                            : AppColors.sunshineYellow,
                                        trackColor: AppColors.inkBlack
                                            .withValues(alpha: 0.18),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 7, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: AppColors.pureWhite
                                            .withValues(alpha: 0.92),
                                        borderRadius:
                                            BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        pct > 0
                                            ? '${(pct * 100).round()}%'
                                            : AppStrings.tr(
                                                isHindi,
                                                AppStrings.newBadge,
                                                AppStrings.newBadgeHi,
                                              ),
                                        style: AppTextStyles.bodySmall(
                                            color: cat.shadowColor),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                        childCount: LearningContentData.homeCategories.length,
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 24)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CurrencyPill extends StatelessWidget {
  final String emoji;
  final String value;
  final Color bg;
  final Color border;
  final Color textColor;
  final VoidCallback onTap;

  const _CurrencyPill({
    required this.emoji,
    required this.value,
    required this.bg,
    required this.border,
    this.textColor = AppColors.textDark,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.pureWhite, width: 2),
          boxShadow: [
            BoxShadow(color: border, offset: const Offset(0, 3), blurRadius: 0),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 14)),
            const SizedBox(width: 4),
            Text(value, style: AppTextStyles.title(color: textColor)),
          ],
        ),
      ),
    );
  }
}

class _IconChip extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _IconChip({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.pureWhite,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.jungleGreen, width: 2),
          boxShadow: const [
            BoxShadow(
              color: AppColors.softShadow,
              offset: Offset(0, 3),
              blurRadius: 4,
            ),
          ],
        ),
        child: Icon(icon, color: AppColors.deepForest, size: 22),
      ),
    );
  }
}
