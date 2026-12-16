import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/learning_content_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/jungle_background.dart';
import '../../core/widgets/jungle_button.dart';
import '../../core/widgets/jungle_card.dart';
import '../../core/widgets/jungle_mascot.dart';
import '../../core/widgets/jungle_top_bar.dart';
import '../../data/models/adventure_zone.dart';
import '../../data/services/audio_service.dart';
import '../rewards/view_model/progress_view_model.dart';
import 'view_model/adventure_map_view_model.dart';

class AdventureMapScreen extends StatefulWidget {
  const AdventureMapScreen({super.key});

  @override
  State<AdventureMapScreen> createState() => _AdventureMapScreenState();
}

class _AdventureMapScreenState extends State<AdventureMapScreen> {
  final ScrollController _scrollController = ScrollController();
  late final AdventureMapViewModel _mapVm;
  JungleAudioService? _audio;

  @override
  void initState() {
    super.initState();
    _mapVm = AdventureMapViewModel();
    _scrollController.addListener(() {
      _mapVm.updateScrollOffset(_scrollController.offset);
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _audio = context.read<JungleAudioService>();
  }

  @override
  void dispose() {
    _audio?.clearScreenAudio();
    _scrollController.dispose();
    _mapVm.dispose();
    super.dispose();
  }

  void _openZoneSheet(AdventureZone zone, bool unlocked) {
    final progress = context.read<ProgressViewModel>().progress;
    final audio = context.read<JungleAudioService>();

    if (!unlocked) {
      audio.playWrong();
      audio.speak(
          AppStrings.zoneLockedSpeech(zone.requiredStarsToUnlock, zone.name));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: AppColors.coralOrange,
          content: Text(
            AppStrings.zoneLockedSnack(
                zone.requiredStarsToUnlock, zone.name, progress.stars),
            style: AppTextStyles.body(color: AppColors.pureWhite),
          ),
        ),
      );
      return;
    }

    audio.speak(AppStrings.zoneWelcomeSpeech(zone.name));
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.transparent,
      builder: (ctx) {
        final bottomInset = MediaQuery.of(ctx).viewInsets.bottom;
        return Container(
          decoration: BoxDecoration(
            color: AppColors.softCream,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
            border: Border(
              top: BorderSide(color: zone.primaryColor, width: 5),
            ),
          ),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(22, 14, 22, 22 + bottomInset),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 46,
                    height: 5,
                    margin: const EdgeInsets.only(bottom: 14),
                    decoration: BoxDecoration(
                      color: AppColors.cloudGrey,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                Row(
                  children: [
                    JungleMascot(speciesId: zone.mascotId, size: 78),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(zone.name,
                              style: AppTextStyles.displayMedium(
                                  color: AppColors.deepForest)),
                          Text(AppStrings.zoneGuideLabel(zone.mascotName),
                              style:
                                  AppTextStyles.title(color: zone.primaryColor)),
                          Text(zone.subtitle, style: AppTextStyles.bodySmall()),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: List.generate(zone.totalLevels, (idx) {
                    final level = idx + 1;
                    final stars =
                        progress.zoneLevelStars['${zone.id}_$level'] ?? 0;
                    final prevStars = level == 1
                        ? 1
                        : (progress.zoneLevelStars['${zone.id}_${level - 1}'] ??
                            0);
                    final levelUnlocked = level == 1 || prevStars > 0;

                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        child: JungleCard(
                          backgroundColor: levelUnlocked
                              ? AppColors.pureWhite
                              : AppColors.disabledLight,
                          borderColor: levelUnlocked
                              ? zone.primaryColor
                              : AppColors.disabledMid,
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 6),
                          onTap: () {
                            if (!levelUnlocked) {
                              audio.playWrong();
                              return;
                            }
                            context
                                .read<ProgressViewModel>()
                                .recordLastVisited(zone.route, zone.name);
                            Navigator.pop(ctx);
                            context.push(zone.route);
                          },
                          child: Column(
                            children: [
                              Text(
                                levelUnlocked ? 'Level $level' : '🔒 Lv $level',
                                style: AppTextStyles.title(
                                  color: levelUnlocked
                                      ? AppColors.deepForest
                                      : AppColors.disabledDeep,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                List.generate(3, (s) => s < stars ? '⭐' : '☆')
                                    .join(' '),
                                style: const TextStyle(fontSize: 16),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 14),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.warmCream,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    AppStrings.zoneRewardLabel(zone.rewardText),
                    textAlign: TextAlign.center,
                    style: AppTextStyles.bodySmall(color: AppColors.deepForest),
                  ),
                ),
                const SizedBox(height: 16),
                JungleButton(
                  width: double.infinity,
                  label: AppStrings.enterZoneButton(zone.name),
                  emoji: zone.sceneryEmoji,
                  topColor: zone.primaryColor,
                  bottomColor: zone.secondaryColor,
                  shadowColor: AppColors.deepForest,
                  onPressed: () {
                    context
                        .read<ProgressViewModel>()
                        .recordLastVisited(zone.route, zone.name);
                    Navigator.pop(ctx);
                    context.push(zone.route);
                  },
                ),
              ],
            ),
          ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressViewModel>().progress;
    final zones = LearningContentData.adventureZones;

    return ChangeNotifierProvider.value(
      value: _mapVm,
      child: Scaffold(
        body: Consumer<AdventureMapViewModel>(
          builder: (_, mapVm, _) => JungleBackground(
            scrollOffset: mapVm.scrollOffset,
            skyColors: AppColors.adventureMapSky,
            child: Column(
              children: [
                const JungleTopBar(
                  title: AppStrings.mapTitle,
                  speakHint: AppStrings.mapVoiceHint,
                ),
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.fromLTRB(18, 8, 18, 36),
                    itemCount: zones.length,
                    itemBuilder: (context, index) {
                      final zone = zones[index];
                      final unlocked =
                          progress.stars >= zone.requiredStarsToUnlock;
                      final alignLeft = index.isEven;

                      int totalZoneStars = 0;
                      for (int l = 1; l <= zone.totalLevels; l++) {
                        totalZoneStars +=
                            progress.zoneLevelStars['${zone.id}_$l'] ?? 0;
                      }

                      return Column(
                        children: [
                          if (index > 0)
                            SizedBox(
                              height: 44,
                              child: CustomPaint(
                                painter: _PathConnectorPainter(
                                  fromLeft: !alignLeft,
                                  unlocked: unlocked,
                                ),
                                size: const Size(double.infinity, 44),
                              ),
                            ),
                          Align(
                            alignment: alignLeft
                                ? Alignment.centerLeft
                                : Alignment.centerRight,
                            child: FractionallySizedBox(
                              widthFactor: 0.88,
                              child: JungleCard(
                                gradient: unlocked
                                    ? LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          zone.primaryColor,
                                          zone.secondaryColor,
                                        ],
                                      )
                                    : const LinearGradient(
                                        colors: [
                                          AppColors.disabledMid,
                                          AppColors.disabledDeep,
                                        ],
                                      ),
                                shadowColor: unlocked
                                    ? AppColors.deepForest
                                    : AppColors.disabledStroke,
                                padding: const EdgeInsets.all(16),
                                onTap: () => _openZoneSheet(zone, unlocked),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 72,
                                      height: 72,
                                      decoration: BoxDecoration(
                                        color: AppColors.pureWhite
                                            .withValues(alpha: 0.92),
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                            color: AppColors.pureWhite,
                                            width: 2.5),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: AppColors.softShadow,
                                            blurRadius: 6,
                                            offset: Offset(0, 3),
                                          ),
                                        ],
                                      ),
                                      child: Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          JungleMascot(
                                            speciesId: zone.mascotId,
                                            size: 62,
                                            animate: unlocked,
                                          ),
                                          if (!unlocked)
                                            Container(
                                              decoration: BoxDecoration(
                                                color: AppColors.inkBlack
                                                    .withValues(alpha: 0.45),
                                                shape: BoxShape.circle,
                                              ),
                                              child: const Center(
                                                child: Text('🔒',
                                                    style: TextStyle(
                                                        fontSize: 24)),
                                              ),
                                            ),
                                        ],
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
                                              Container(
                                                padding: const EdgeInsets.all(4),
                                                decoration: BoxDecoration(
                                                  color: AppColors.pureWhite
                                                      .withValues(alpha: 0.92),
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: Text(zone.sceneryEmoji,
                                                    style: const TextStyle(
                                                        fontSize: 18)),
                                              ),
                                              const SizedBox(width: 8),
                                              Expanded(
                                                child: Text(
                                                  zone.name,
                                                  style: AppTextStyles.headline(
                                                      color:
                                                          AppColors.pureWhite),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            unlocked
                                                ? zone.subtitle
                                                : AppStrings
                                                    .unlockAtStarsLabel(zone
                                                        .requiredStarsToUnlock),
                                            style: AppTextStyles.bodySmall(
                                              color: AppColors.pureWhite
                                                  .withValues(alpha: 0.92),
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: AppColors.pureWhite
                                                  .withValues(alpha: 0.22),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              unlocked
                                                  ? '⭐ $totalZoneStars/${zone.totalLevels * 3} • ${zone.mascotName}'
                                                  : AppStrings
                                                      .earnMoreStarsLabel(
                                                          zone.requiredStarsToUnlock -
                                                              progress.stars),
                                              style: AppTextStyles.bodySmall(
                                                  color: AppColors.pureWhite),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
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

class _PathConnectorPainter extends CustomPainter {
  final bool fromLeft;
  final bool unlocked;

  _PathConnectorPainter({required this.fromLeft, required this.unlocked});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = unlocked
          ? AppColors.sunshineYellow
          : AppColors.pureWhite.withValues(alpha: 0.5);
    final startX = fromLeft ? size.width * 0.28 : size.width * 0.72;
    final endX = fromLeft ? size.width * 0.72 : size.width * 0.28;

    for (int i = 0; i < 4; i++) {
      final t = (i + 0.5) / 4;
      final x = startX + (endX - startX) * t;
      final y = size.height * t;
      canvas.drawCircle(Offset(x, y), 6, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _PathConnectorPainter oldDelegate) =>
      oldDelegate.fromLeft != fromLeft || oldDelegate.unlocked != unlocked;
}
