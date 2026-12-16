import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/responsive_utils.dart';
import '../../core/widgets/jungle_background.dart';
import '../../core/widgets/jungle_card.dart';
import '../../core/widgets/jungle_top_bar.dart';
import '../rewards/view_model/progress_view_model.dart';
import '../settings/view_model/settings_view_model.dart';

class MiniGameInfo {
  final String id;
  final String title;
  final String subtitle;
  final String emoji;
  final Color color;
  final Color shadowColor;

  const MiniGameInfo({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.emoji,
    required this.color,
    required this.shadowColor,
  });
}

class MiniGamesHubScreen extends StatelessWidget {
  const MiniGamesHubScreen({super.key});

  static const List<MiniGameInfo> games = [
    MiniGameInfo(
      id: 'match_alphabet',
      title: AppStrings.gameMatchAlphabetTitle,
      subtitle: AppStrings.gameMatchAlphabetSub,
      emoji: '🔤',
      color: AppColors.jungleGreen,
      shadowColor: AppColors.deepForest,
    ),
    MiniGameInfo(
      id: 'count_fruits',
      title: AppStrings.gameCountFruitsTitle,
      subtitle: AppStrings.gameCountFruitsSub,
      emoji: '🍓',
      color: AppColors.coralOrange,
      shadowColor: AppColors.burntOrange,
    ),
    MiniGameInfo(
      id: 'find_animal',
      title: AppStrings.gameFindAnimalTitle,
      subtitle: AppStrings.gameFindAnimalSub,
      emoji: '🦁',
      color: AppColors.sunshineYellow,
      shadowColor: AppColors.amberGoldDark,
    ),
    MiniGameInfo(
      id: 'color_matching',
      title: AppStrings.gameColorMatchTitle,
      subtitle: AppStrings.gameColorMatchSub,
      emoji: '🎨',
      color: AppColors.berryPink,
      shadowColor: AppColors.berryPinkDeep,
    ),
    MiniGameInfo(
      id: 'shape_sorting',
      title: AppStrings.gameShapeSortTitle,
      subtitle: AppStrings.gameShapeSortSub,
      emoji: '🔷',
      color: AppColors.skyBlue,
      shadowColor: AppColors.skyBlueDeep,
    ),
    MiniGameInfo(
      id: 'memory_card',
      title: AppStrings.gameMemoryTitle,
      subtitle: AppStrings.gameMemorySub,
      emoji: '🃏',
      color: AppColors.orchidPurple,
      shadowColor: AppColors.plumPurple,
    ),
    MiniGameInfo(
      id: 'drag_puzzle',
      title: AppStrings.gameDragPuzzleTitle,
      subtitle: AppStrings.gameDragPuzzleSub,
      emoji: '🧩',
      color: AppColors.aquaTeal,
      shadowColor: AppColors.aquaTealDeep,
    ),
    MiniGameInfo(
      id: 'odd_one_out',
      title: AppStrings.gameOddOneTitle,
      subtitle: AppStrings.gameOddOneSub,
      emoji: '🔍',
      color: AppColors.magentaPink,
      shadowColor: AppColors.magentaDeep,
    ),
    MiniGameInfo(
      id: 'missing_number',
      title: AppStrings.gameMissingNumTitle,
      subtitle: AppStrings.gameMissingNumSub,
      emoji: '🔢',
      color: AppColors.royalBlue,
      shadowColor: AppColors.navyBlueDark,
    ),
    MiniGameInfo(
      id: 'word_matching',
      title: AppStrings.gameWordMatchTitle,
      subtitle: AppStrings.gameWordMatchSub,
      emoji: '📖',
      color: AppColors.indigoBright,
      shadowColor: AppColors.indigoNight,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final highScores =
        context.watch<ProgressViewModel>().progress.gameHighScores;
    final isHindi = context.watch<SettingsViewModel>().isHindiMode;
    final cols = ResponsiveUtils.gridColumns(context, mobile: 2, tablet: 3);

    return Scaffold(
      body: JungleBackground(
        child: Column(
          children: [
            JungleTopBar(
              title: AppStrings.tr(
                isHindi,
                AppStrings.arcadeTitle,
                AppStrings.miniGamesTitleHi,
              ),
              speakHint: AppStrings.arcadeVoiceHint,
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 26),
                itemCount: games.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: cols,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio:
                      ResponsiveUtils.isTablet(context) ? 0.90 : 0.80,
                ),
                itemBuilder: (_, i) {
                  final g = games[i];
                  final best = highScores[g.id] ?? 0;
                  final lightBg = g.color == AppColors.sunshineYellow;

                  return JungleCard(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [g.color.withValues(alpha: 0.88), g.color],
                    ),
                    shadowColor: g.shadowColor,
                    onTap: () {
                      context
                          .read<ProgressViewModel>()
                          .recordLastVisited('/mini-games/play/${g.id}', g.title);
                      context.push('/mini-games/play/${g.id}');
                    },
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color:
                                    AppColors.pureWhite.withValues(alpha: 0.94),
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
                                child: Text(g.emoji,
                                    style: const TextStyle(fontSize: 28)),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Flexible(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: AppColors.pureWhite,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  '🏆 $best',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.bodySmall(
                                      color: AppColors.deepForest),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        Text(
                          g.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.title(
                            color: lightBg
                                ? AppColors.textDark
                                : AppColors.pureWhite,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          g.subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodySmall(
                            color: lightBg
                                ? AppColors.textMuted
                                : AppColors.pureWhite.withValues(alpha: 0.92),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
