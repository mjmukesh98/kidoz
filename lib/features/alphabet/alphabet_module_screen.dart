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
import '../../data/services/audio_service.dart';
import '../rewards/view_model/progress_view_model.dart';
import '../settings/view_model/settings_view_model.dart';
import 'view_model/alphabet_view_model.dart';

class AlphabetModuleScreen extends StatefulWidget {
  const AlphabetModuleScreen({super.key});

  @override
  State<AlphabetModuleScreen> createState() => _AlphabetModuleScreenState();
}

class _AlphabetModuleScreenState extends State<AlphabetModuleScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final ScrollController _letterStripController = ScrollController();
  int _lastAutoScrolledIndex = -1;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _letterStripController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _scrollToSelectedLetter(int index) {
    if (_lastAutoScrolledIndex == index || !_letterStripController.hasClients) {
      return;
    }
    _lastAutoScrolledIndex = index;
    final targetOffset = (index * 56.0 - 100.0)
        .clamp(0.0, _letterStripController.position.maxScrollExtent);
    _letterStripController.animateTo(
      targetOffset,
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOutCubic,
    );
  }

  Color _readableAccent(Color c) {
    if (c == AppColors.sunshineYellow ||
        c == AppColors.amberGold ||
        c == AppColors.mangoOrange ||
        c == AppColors.marigold) {
      return AppColors.amberGoldDark;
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
      create: (ctx) => AlphabetViewModel(
        ctx.read<JungleAudioService>(),
        ctx.read<ProgressViewModel>(),
      ),
      child: Consumer<AlphabetViewModel>(
        builder: (context, vm, _) {
          final completedLetters = context
              .watch<ProgressViewModel>()
              .progress
              .completedLetters;
          final pct = (completedLetters.length / 26.0).clamp(0.0, 1.0);
          final isHindi = context.watch<SettingsViewModel>().isHindiMode;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _scrollToSelectedLetter(vm.selectedIndex);
          });

          return Scaffold(
            body: Stack(
              children: [
                JungleBackground(
                  child: Column(
                    children: [
                      const JungleTopBar(
                        title: AppStrings.alphabetTitle,
                        speakHint: AppStrings.alphabetVoiceHint,
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                        child: Row(
                          children: [
                            Expanded(
                              child: StarProgressBar(
                                progress: pct,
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
                                '${completedLetters.length}/26 ⭐',
                                style: AppTextStyles.bodySmall(
                                    color: AppColors.deepForest),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.pureWhite.withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                                color: AppColors.jungleGreen, width: 2),
                          ),
                          child: TabBar(
                            controller: _tabController,
                            indicator: BoxDecoration(
                              color: AppColors.jungleGreen,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            indicatorSize: TabBarIndicatorSize.tab,
                            labelColor: AppColors.pureWhite,
                            unselectedLabelColor: AppColors.deepForest,
                            labelStyle: AppTextStyles.bodySmall(),
                            dividerColor: AppColors.transparent,
                            tabs: const [
                              Tab(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(AppStrings.alphabetTabLearn),
                                ),
                              ),
                              Tab(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(AppStrings.alphabetTabTrace),
                                ),
                              ),
                              Tab(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(AppStrings.alphabetTabMatch),
                                ),
                              ),
                              Tab(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(AppStrings.alphabetTabMissing),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: TabBarView(
                          controller: _tabController,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            _buildLearnTab(vm, completedLetters),
                            _buildTraceTab(vm, isHindi),
                            _buildMatchTab(context, vm),
                            _buildMissingTab(vm),
                          ],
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

  Widget _buildLearnTab(AlphabetViewModel vm, List<String> completedLetters) {
    final current = vm.currentItem;
    final isDone = completedLetters.contains(current.letter);
    final pillAccent = _readableAccent(current.cardColor);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        SizedBox(
          height: 54,
          child: ListView.separated(
            controller: _letterStripController,
            scrollDirection: Axis.horizontal,
            itemCount: vm.items.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (_, i) {
              final item = vm.items[i];
              final selected = i == vm.selectedIndex;
              final mastered = completedLetters.contains(item.letter);
              return GestureDetector(
                onTap: () => vm.selectLetter(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 48,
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
                              color: item.cardColor.withValues(alpha: 0.45),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ]
                        : null,
                  ),
                  child: Center(
                    child: Text(
                      item.letter,
                      style: AppTextStyles.headline(
                        color: selected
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
        const SizedBox(height: 16),
        JungleCard(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              current.cardColor.withValues(alpha: 0.88),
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
                        color: AppColors.pureWhite.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Text(
                        current.phonetic,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style:
                            AppTextStyles.bodySmall(color: AppColors.pureWhite),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 7),
                        decoration: BoxDecoration(
                          color: AppColors.pureWhite,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.volume_up_rounded,
                                color: pillAccent, size: 22),
                            const SizedBox(width: 4),
                            Text(
                              AppStrings.tapCardToHear,
                              style: AppTextStyles.bodySmall(color: pillAccent),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        '${current.letter}${current.letter.toLowerCase()}',
                        style: AppTextStyles.displayLarge(
                                color: AppColors.pureWhite)
                            .copyWith(fontSize: 66),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Container(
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
                    child:
                        Text(current.emoji, style: const TextStyle(fontSize: 64)),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // Visual Letter + Word Breakdown for early reading clarity
              Wrap(
                alignment: WrapAlignment.center,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: 6,
                runSpacing: 6,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.sunshineYellow,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      current.word.isNotEmpty
                          ? current.word.substring(0, 1)
                          : current.letter,
                      style: AppTextStyles.displayMedium(
                          color: AppColors.deepForest),
                    ),
                  ),
                  Text(
                    '+',
                    style: AppTextStyles.headline(color: AppColors.pureWhite),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.pureWhite.withValues(alpha: 0.24),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      current.word.length > 1 ? current.word.substring(1) : '',
                      style: AppTextStyles.displayMedium(
                          color: AppColors.pureWhite),
                    ),
                  ),
                  Text(
                    '= ${current.word}!',
                    style: AppTextStyles.headline(color: AppColors.pureWhite),
                  ),
                ],
              ),
              if (LearningContentData.alphabetHindiHints[current.letter] !=
                  null) ...[
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: vm.speakHindiWord,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.warmCream,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: AppColors.sunshineYellow, width: 1.5),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Flexible(
                          child: Text(
                            '🇮🇳 हिंदी: ${LearningContentData.alphabetHindiHints[current.letter]!.$1} (${LearningContentData.alphabetHindiHints[current.letter]!.$2})',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.bodySmall(
                                color: AppColors.deepForest),
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Icon(Icons.volume_up_rounded,
                            size: 18, color: AppColors.coralOrangeDark),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.pureWhite.withValues(alpha: 0.92),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  '💡 ${current.funFact}',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body(color: AppColors.textDark),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: JungleButton.sky(
                label: AppStrings.prevLabel,
                icon: Icons.chevron_left_rounded,
                onPressed: vm.selectedIndex > 0 ? vm.prevLetter : null,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 3,
              child: JungleButton(
                label: isDone
                    ? AppStrings.alphabetLearnedAgain
                    : AppStrings.alphabetMarkLearned,
                emoji: '⭐',
                onPressed: () => vm.markLetterLearned(isDone),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: JungleButton.coral(
                label: AppStrings.nextLabel,
                icon: Icons.chevron_right_rounded,
                onPressed:
                    vm.selectedIndex < vm.items.length - 1 ? vm.nextLetter : null,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTraceTab(AlphabetViewModel vm, bool isHindi) {
    const inkColors = [
      AppColors.jungleGreen,
      AppColors.coralOrange,
      AppColors.skyBlue,
      AppColors.berryPink,
      AppColors.orchidPurple,
    ];
    final current = vm.currentItem;
    final suggestion = vm.traceSuggestion(isHindi: isHindi);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      child: Column(
        children: [
          Text(
            AppStrings.alphabetTracePrompt(current.letter),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.title(color: AppColors.deepForest),
          ),
          const SizedBox(height: 6),
          GestureDetector(
            onTap: () => context.read<JungleAudioService>().speak(
                  suggestion,
                  languageCode: isHindi ? 'hi-IN' : 'en-US',
                ),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: vm.isTraceReady
                    ? AppColors.mintSuccess
                    : AppColors.warmCream,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: vm.isTraceReady
                      ? AppColors.jungleGreen
                      : AppColors.sunshineYellowDark.withValues(alpha: 0.45),
                  width: 1.5,
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.volume_up_rounded,
                        size: 16,
                        color: AppColors.deepForest,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          suggestion,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodySmall(
                            color: AppColors.deepForest,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  StarProgressBar(
                    progress: vm.traceCompletionRatio,
                    height: 7,
                    fillColor: vm.isTraceReady
                        ? AppColors.jungleGreen
                        : AppColors.coralOrange,
                    trackColor: AppColors.pureWhite.withValues(alpha: 0.85),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: inkColors.map((c) {
              final active = c == vm.traceColor;
              return GestureDetector(
                onTap: () => vm.setTraceColor(c),
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: c,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: active ? AppColors.textDark : AppColors.pureWhite,
                      width: active ? 3.5 : 2,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: JungleCard(
              padding: EdgeInsets.zero,
              borderColor: AppColors.jungleGreen,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Stack(
                  children: [
                    Center(
                      child: Text(
                        '${current.letter} ${current.letter.toLowerCase()}',
                        style: AppTextStyles.displayLarge(
                          color: AppColors.jungleGreen.withValues(alpha: 0.16),
                        ).copyWith(fontSize: 150),
                      ),
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onPanStart: (d) => vm.startStroke(d.localPosition),
                      onPanUpdate: (d) => vm.updateStroke(d.localPosition),
                      child: CustomPaint(
                        painter: _TraceCanvasPainter(
                          strokes: vm.strokes,
                          color: vm.traceColor,
                        ),
                        size: Size.infinite,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: JungleButton.coral(
                  label: AppStrings.clearLabel,
                  icon: Icons.refresh_rounded,
                  onPressed: vm.clearStrokes,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: JungleButton(
                  label: AppStrings.alphabetTraceFinish,
                  emoji: '✨',
                  onPressed: vm.strokes.isEmpty
                      ? null
                      : () async {
                          final ok =
                              await vm.completeTracing(isHindi: isHindi);
                          if (!ok && mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                backgroundColor: AppColors.coralOrange,
                                duration: const Duration(seconds: 2),
                                content: Text(
                                  AppStrings.tr(
                                    isHindi,
                                    AppStrings.traceTooShortHint,
                                    AppStrings.traceTooShortHintHi,
                                  ),
                                  style: AppTextStyles.body(
                                      color: AppColors.pureWhite),
                                ),
                              ),
                            );
                          }
                        },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMatchTab(BuildContext context, AlphabetViewModel vm) {
    final target = vm.quizTarget;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      children: [
        JungleCard(
          gradient: AppColors.oceanGradient,
          padding: const EdgeInsets.all(20),
          onTap: () => context.read<JungleAudioService>().speak(
              'Which picture starts with the letter ${target.letter}?'),
          child: Column(
            children: [
              Text(AppStrings.alphabetQuizPrompt,
                  style: AppTextStyles.title(color: AppColors.pureWhite)),
              const SizedBox(height: 6),
              Text(
                target.letter,
                style: AppTextStyles.displayLarge(color: AppColors.pureWhite)
                    .copyWith(fontSize: 64),
              ),
              Text(AppStrings.alphabetQuizSub,
                  style: AppTextStyles.bodySmall(
                      color: AppColors.pureWhite.withValues(alpha: 0.9))),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: vm.selectedQuizOpt == null
                ? AppColors.warmCream
                : (vm.selectedQuizOpt == vm.quizTargetIdx
                    ? AppColors.mintSuccess
                    : AppColors.errorTint),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            vm.selectedQuizOpt == null
                ? AppStrings.matchHintBanner
                : (vm.selectedQuizOpt == vm.quizTargetIdx
                    ? AppStrings.matchSuccessBanner
                    : AppStrings.matchTryAgainBanner),
            textAlign: TextAlign.center,
            style: AppTextStyles.bodySmall(color: AppColors.deepForest),
          ),
        ),
        const SizedBox(height: 12),
        ...vm.quizOptions.map((idx) {
          final opt = vm.items[idx];
          final isPicked = vm.selectedQuizOpt == idx;
          final isRight = idx == vm.quizTargetIdx;
          Color bg = AppColors.pureWhite;
          if (isPicked) {
            bg = isRight ? AppColors.mintSuccess : AppColors.errorTint;
          }
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: JungleCard(
              backgroundColor: bg,
              borderColor: isPicked
                  ? (isRight ? AppColors.jungleGreen : AppColors.coralOrange)
                  : AppColors.pureWhite,
              onTap: () => vm.answerMatchQuiz(idx),
              child: Row(
                children: [
                  Text(opt.emoji, style: const TextStyle(fontSize: 42)),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(opt.word,
                        style: AppTextStyles.headline(
                            color: AppColors.deepForest)),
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

  Widget _buildMissingTab(AlphabetViewModel vm) {
    final answer = vm.missingAnswer;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      children: [
        JungleCard(
          backgroundColor: AppColors.warmCream,
          borderColor: AppColors.sunshineYellow,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(AppStrings.alphabetMissingTitle,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.headline(color: AppColors.deepForest)),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(4, (i) {
                  final letter = vm.items[vm.missingStartIdx + i].letter;
                  final isBlank = i == vm.missingOffset;
                  final solved =
                      isBlank && vm.selectedMissingChoice == answer;
                  return Flexible(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: 62,
                      height: 70,
                      decoration: BoxDecoration(
                        color: isBlank
                            ? (solved
                                ? AppColors.jungleGreen
                                : AppColors.sunshineYellow)
                            : AppColors.pureWhite,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                            color: AppColors.deepForest, width: 2.5),
                      ),
                      child: Center(
                        child: Text(
                          isBlank ? (solved ? answer : '?') : letter,
                          style: AppTextStyles.displayMedium(
                            color: solved
                                ? AppColors.pureWhite
                                : AppColors.deepForest,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Text(AppStrings.alphabetMissingTap,
            textAlign: TextAlign.center, style: AppTextStyles.title()),
        const SizedBox(height: 14),
        Row(
          children: vm.missingChoices.map((ch) {
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: JungleButton.sky(
                  label: ch,
                  height: 68,
                  onPressed: () => vm.answerMissingPuzzle(ch),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _TraceCanvasPainter extends CustomPainter {
  final List<List<Offset>> strokes;
  final Color color;

  _TraceCanvasPainter({required this.strokes, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    // Classic kids' handwriting guide lines (top, dashed middle, baseline)
    final guidePaint = Paint()
      ..color = AppColors.jungleGreen.withValues(alpha: 0.22)
      ..strokeWidth = 1.6;
    final topY = size.height * 0.22;
    final midY = size.height * 0.50;
    final baseY = size.height * 0.78;
    canvas.drawLine(Offset(18, topY), Offset(size.width - 18, topY), guidePaint);
    canvas.drawLine(Offset(18, baseY), Offset(size.width - 18, baseY), guidePaint);

    // Dashed midline
    double x = 18;
    while (x < size.width - 22) {
      canvas.drawLine(
        Offset(x, midY),
        Offset((x + 10).clamp(0, size.width - 18), midY),
        guidePaint,
      );
      x += 18;
    }

    // Gentle green start indicator dot near the top center when canvas is empty
    if (strokes.isEmpty) {
      final startDot = Offset(size.width * 0.5, topY);
      canvas.drawCircle(
        startDot,
        11,
        Paint()..color = AppColors.jungleGreen.withValues(alpha: 0.22),
      );
      canvas.drawCircle(
        startDot,
        5.5,
        Paint()..color = AppColors.jungleGreen,
      );
    }

    final paint = Paint()
      ..color = color
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    final dotPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    for (final stroke in strokes) {
      if (stroke.isEmpty) continue;
      if (stroke.length == 1) {
        canvas.drawCircle(stroke.first, paint.strokeWidth / 2, dotPaint);
        continue;
      }
      final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (int i = 1; i < stroke.length; i++) {
        path.lineTo(stroke[i].dx, stroke[i].dy);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _TraceCanvasPainter oldDelegate) => true;
}
