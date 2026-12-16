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
import '../../core/widgets/jungle_top_bar.dart';
import '../../core/widgets/star_progress_bar.dart';
import '../../data/models/hindi_item.dart';
import '../../data/services/audio_service.dart';
import '../rewards/view_model/progress_view_model.dart';
import 'view_model/hindi_view_model.dart';

class HindiModuleScreen extends StatefulWidget {
  const HindiModuleScreen({super.key});

  @override
  State<HindiModuleScreen> createState() => _HindiModuleScreenState();
}

class _HindiModuleScreenState extends State<HindiModuleScreen> {
  final ScrollController _stripController = ScrollController();
  int _lastScrolledIdx = -1;
  HindiGroup? _lastGroup;

  @override
  void dispose() {
    _stripController.dispose();
    super.dispose();
  }

  void _scrollToSelected(HindiGroup group, int index) {
    if (_lastGroup == group && _lastScrolledIdx == index) return;
    if (!_stripController.hasClients) return;
    _lastGroup = group;
    _lastScrolledIdx = index;
    final offset = (index * 60.0 - 96.0)
        .clamp(0.0, _stripController.position.maxScrollExtent);
    _stripController.animateTo(
      offset,
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
    );
  }

  Color _readableAccent(Color c) {
    if (c == AppColors.sunshineYellow ||
        c == AppColors.amberGold ||
        c == AppColors.marigold ||
        c == AppColors.lionManeLight ||
        c == AppColors.mangoOrange) {
      return AppColors.burntOrange;
    }
    if (c == AppColors.leafLime || c == AppColors.seafoam) {
      return AppColors.deepForest;
    }
    if (c == AppColors.cyanBright || c == AppColors.pastelCyan) {
      return AppColors.cyanDark;
    }
    return c;
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => HindiViewModel(
        ctx.read<JungleAudioService>(),
        ctx.read<ProgressViewModel>(),
      ),
      child: Consumer<HindiViewModel>(
        builder: (context, vm, _) {
          final progress = context.watch<ProgressViewModel>().progress;
          final totalHindi = LearningContentData.hindiItems.length;
          final learnedCount = progress.completedHindiSymbols.length;
          final pct = totalHindi > 0
              ? (learnedCount / totalHindi).clamp(0.0, 1.0)
              : 0.0;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _scrollToSelected(vm.selectedGroup, vm.selectedIndex);
          });

          return Scaffold(
            body: Stack(
              children: [
                JungleBackground(
                  skyColors: AppColors.hindiSky,
                  child: Column(
                    children: [
                      const JungleTopBar(
                        title: AppStrings.hindiTitle,
                        speakHint: AppStrings.hindiVoiceHint,
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: StarProgressBar(
                                progress: pct,
                                height: 10,
                                fillColor: AppColors.coralOrange,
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
                                '$learnedCount/$totalHindi ⭐',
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
                                label: AppStrings.hindiLearnTab,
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
                                label: AppStrings.hindiQuizTab,
                                emoji: '🎯',
                                height: 46,
                                topColor: vm.quizMode
                                    ? AppColors.coralOrange
                                    : AppColors.disabledMid,
                                bottomColor: vm.quizMode
                                    ? AppColors.coralOrangeDark
                                    : AppColors.disabledDark,
                                shadowColor: vm.quizMode
                                    ? AppColors.burntOrange
                                    : AppColors.disabledDeep,
                                onPressed: () => vm.setQuizMode(true),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 44,
                        child: ListView(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          children: HindiGroup.values.map((group) {
                            final active = vm.selectedGroup == group;
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: ChoiceChip(
                                label: Text(
                                  '${group.emoji} ${group.hindiLabel} (${group.englishLabel})',
                                ),
                                selected: active,
                                selectedColor: AppColors.marigold,
                                backgroundColor: AppColors.pureWhite,
                                labelStyle: AppTextStyles.bodySmall(
                                  color: active
                                      ? AppColors.textDark
                                      : AppColors.deepForest,
                                ),
                                onSelected: (_) => vm.selectGroup(group),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: vm.quizMode
                            ? _buildQuizView(vm)
                            : _buildLearnView(vm),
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

  Widget _buildLearnView(HindiViewModel vm) {
    final items = vm.groupItems;
    final current = vm.currentItem;
    final isDone = vm.isSymbolLearned(current.symbol);
    final readableAccent = _readableAccent(current.cardColor);
    final lightCard = current.cardColor == AppColors.marigold ||
        current.cardColor == AppColors.sunshineYellow;
    final cardFg = lightCard ? AppColors.textDark : AppColors.pureWhite;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 2, 16, 24),
      children: [
        SizedBox(
          height: 54,
          child: ListView.separated(
            controller: _stripController,
            scrollDirection: Axis.horizontal,
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final item = items[i];
              final selected = i == vm.selectedIndex;
              final mastered = vm.isSymbolLearned(item.symbol);
              final selectedLight = item.cardColor == AppColors.marigold ||
                  item.cardColor == AppColors.sunshineYellow;
              return GestureDetector(
                onTap: () => vm.selectIndex(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  constraints: const BoxConstraints(minWidth: 52),
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: selected
                        ? item.cardColor
                        : (mastered
                            ? AppColors.mintSuccess
                            : AppColors.pureWhite),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: selected ? AppColors.pureWhite : item.cardColor,
                      width: 2.2,
                    ),
                    boxShadow: selected
                        ? [
                            BoxShadow(
                              color: item.cardColor.withValues(alpha: 0.4),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : null,
                  ),
                  child: Center(
                    child: Text(
                      item.symbol,
                      style: AppTextStyles.headline(
                        color: selected && !selectedLight
                            ? AppColors.pureWhite
                            : AppColors.textDark,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 14),
        JungleCard(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              current.cardColor.withValues(alpha: 0.9),
              current.cardColor,
            ],
          ),
          shadowColor: AppColors.deepForest.withValues(alpha: 0.35),
          padding: const EdgeInsets.all(20),
          onTap: vm.speakCurrent,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: lightCard
                            ? AppColors.pureWhite.withValues(alpha: 0.72)
                            : AppColors.pureWhite.withValues(alpha: 0.24),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        '${current.transliteration} • ${current.pronunciationGuide}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.bodySmall(color: cardFg),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.pureWhite,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.volume_up_rounded,
                                color: readableAccent, size: 22),
                            const SizedBox(width: 4),
                            Text(
                              AppStrings.hindiListenBtn,
                              style: AppTextStyles.bodySmall(
                                  color: readableAccent),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        current.symbol,
                        style: AppTextStyles.displayLarge(color: cardFg)
                            .copyWith(
                                fontSize:
                                    current.symbol.length > 2 ? 48 : 78),
                      ),
                    ),
                  ),
                  const SizedBox(width: 18),
                  Flexible(
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 140),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.pureWhite.withValues(alpha: 0.94),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: const [
                          BoxShadow(
                            color: AppColors.softShadow,
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          current.emoji,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: current.emoji.length > 4 ? 28 : 58,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                '${current.symbol} से ${current.word}',
                textAlign: TextAlign.center,
                style: AppTextStyles.displayMedium(color: cardFg),
              ),
              const SizedBox(height: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.sunshineYellow,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  '${current.wordTranslit}  •  ${current.englishMeaning}',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.title(color: AppColors.deepForest),
                ),
              ),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.pureWhite.withValues(alpha: 0.94),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    Text(
                      '🗣️ ${current.spokenHindi}',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.body(color: AppColors.textDark),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      AppStrings.hindiTapWordHint,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.bodySmall(color: readableAccent),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: JungleButton.sky(
                label: AppStrings.prevLabel,
                icon: Icons.chevron_left_rounded,
                onPressed: vm.selectedIndex > 0 ? vm.prevItem : null,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 3,
              child: JungleButton(
                label: isDone
                    ? AppStrings.hindiLearnedAgain
                    : AppStrings.hindiMarkLearned,
                emoji: '⭐',
                onPressed: vm.markLearned,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: JungleButton.coral(
                label: AppStrings.nextLabel,
                icon: Icons.chevron_right_rounded,
                onPressed: vm.selectedIndex < items.length - 1
                    ? vm.nextItem
                    : null,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuizView(HindiViewModel vm) {
    final target = vm.quizTarget;
    final pickedSymbol = vm.selectedQuizSymbol;
    final isPickedCorrect = pickedSymbol == target.symbol;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        JungleCard(
          gradient: AppColors.hindiGradient,
          shadowColor: AppColors.burntOrange,
          padding: const EdgeInsets.all(20),
          onTap: vm.speakQuizPrompt,
          child: Column(
            children: [
              Text(
                AppStrings.hindiQuizPrompt,
                textAlign: TextAlign.center,
                style: AppTextStyles.headline(color: AppColors.pureWhite),
              ),
              const SizedBox(height: 10),
              Text(
                target.word,
                textAlign: TextAlign.center,
                style: AppTextStyles.displayLarge(color: AppColors.pureWhite)
                    .copyWith(fontSize: 42),
              ),
              Text(
                '(${target.wordTranslit} • ${target.englishMeaning})',
                textAlign: TextAlign.center,
                style: AppTextStyles.body(
                  color: AppColors.pureWhite.withValues(alpha: 0.92),
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.pureWhite,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.volume_up_rounded,
                        color: AppColors.coralOrangeDark, size: 22),
                    const SizedBox(width: 6),
                    Text(
                      AppStrings.hindiQuizListenAgain,
                      style: AppTextStyles.title(
                          color: AppColors.coralOrangeDark),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (pickedSymbol != null) ...[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color:
                  isPickedCorrect ? AppColors.mintSuccess : AppColors.errorTint,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isPickedCorrect
                    ? AppColors.jungleGreen
                    : AppColors.coralOrange,
                width: 2,
              ),
            ),
            child: Text(
              isPickedCorrect
                  ? AppStrings.hindiQuizCorrect
                  : AppStrings.hindiQuizRetry,
              textAlign: TextAlign.center,
              style: AppTextStyles.title(color: AppColors.deepForest),
            ),
          ),
        ],
        const SizedBox(height: 14),
        ...vm.quizOptions.map((opt) {
          final isPicked = pickedSymbol == opt.symbol;
          final isRight = opt.symbol == target.symbol;
          final accent = _readableAccent(opt.cardColor);
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: JungleCard(
              backgroundColor: isPicked
                  ? (isRight ? AppColors.mintSuccess : AppColors.errorTint)
                  : AppColors.pureWhite,
              borderColor: isPicked
                  ? (isRight ? AppColors.jungleGreen : AppColors.coralOrange)
                  : accent,
              onTap: () => vm.answerQuiz(opt),
              child: Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          opt.symbol,
                          style: AppTextStyles.displayMedium(color: accent),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 62),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(opt.emoji,
                          style: const TextStyle(fontSize: 32)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(opt.word,
                            style: AppTextStyles.headline(
                                color: AppColors.deepForest)),
                        Text('${opt.wordTranslit} (${opt.englishMeaning})',
                            style: AppTextStyles.bodySmall(
                                color: AppColors.textMuted)),
                      ],
                    ),
                  ),
                  if (isPicked)
                    Text(isRight ? '✅' : '💫',
                        style: const TextStyle(fontSize: 26)),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
