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
import 'view_model/numbers_view_model.dart';

class NumbersModuleScreen extends StatefulWidget {
  const NumbersModuleScreen({super.key});

  @override
  State<NumbersModuleScreen> createState() => _NumbersModuleScreenState();
}

class _NumbersModuleScreenState extends State<NumbersModuleScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => NumbersViewModel(
        ctx.read<JungleAudioService>(),
        ctx.read<ProgressViewModel>(),
      ),
      child: Consumer<NumbersViewModel>(
        builder: (context, vm, _) {
          final completedNumbers = context
              .watch<ProgressViewModel>()
              .progress
              .completedNumbers;
          final isHindi = context.watch<SettingsViewModel>().isHindiMode;
          final pct = (completedNumbers.length / 100.0).clamp(0.0, 1.0);

          return Scaffold(
            body: Stack(
              children: [
                JungleBackground(
                  skyColors: AppColors.numbersSky,
                  child: Column(
                    children: [
                      const JungleTopBar(
                        title: AppStrings.numbersTitle,
                        speakHint: AppStrings.numbersVoiceHint,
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
                                '${completedNumbers.length}/100 ⭐',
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
                            color: AppColors.pureWhite.withValues(alpha: 0.92),
                            borderRadius: BorderRadius.circular(22),
                            border: Border.all(
                                color: AppColors.coralOrange, width: 2),
                          ),
                          child: TabBar(
                            controller: _tabController,
                            indicator: BoxDecoration(
                              color: AppColors.coralOrange,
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
                                  child: Text(AppStrings.numbersTab100),
                                ),
                              ),
                              Tab(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(AppStrings.numbersTabTrace),
                                ),
                              ),
                              Tab(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(AppStrings.numbersTabMath),
                                ),
                              ),
                              Tab(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(AppStrings.numbersTabCount),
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
                            _buildExplorerTab(vm, completedNumbers),
                            _buildTraceTab(vm, isHindi),
                            _buildMathTab(vm),
                            _buildCountingGameTab(vm),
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

  Widget _buildExplorerTab(
      NumbersViewModel vm, List<int> completedNumbers) {
    final item = vm.currentItem;
    final currentRange = NumbersViewModel.ranges[vm.rangeIndex];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Row(
          children: List.generate(NumbersViewModel.ranges.length, (i) {
            final active = i == vm.rangeIndex;
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: ChoiceChip(
                  label: Center(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(NumbersViewModel.ranges[i].$3),
                    ),
                  ),
                  selected: active,
                  selectedColor: AppColors.coralOrange,
                  labelStyle: AppTextStyles.bodySmall(
                    color: active ? AppColors.pureWhite : AppColors.textDark,
                  ),
                  onSelected: (_) => vm.selectRange(i),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 10),
        JungleCard(
          gradient: AppColors.coralGradient,
          shadowColor: AppColors.coralOrangeDark,
          padding: const EdgeInsets.all(20),
          onTap: vm.speakCurrentNumber,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Number ${item.value}',
                      style: AppTextStyles.title(color: AppColors.pureWhite)),
                  const Icon(Icons.volume_up_rounded,
                      color: AppColors.pureWhite, size: 28),
                ],
              ),
              Text(
                '${item.value}',
                style: AppTextStyles.displayLarge(color: AppColors.pureWhite)
                    .copyWith(fontSize: 64),
              ),
              Text(
                item.word,
                textAlign: TextAlign.center,
                style: AppTextStyles.displayMedium(
                    color: AppColors.sunshineYellow),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: vm.speakHindiNumber,
                child: Builder(
                  builder: (_) {
                    final (hDigits, hWord, hTranslit) =
                        LearningContentData.numberToHindi(item.value);
                    return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.warmCream,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Flexible(
                            child: Text(
                              '🇮🇳 $hDigits • $hWord ($hTranslit)',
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
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              if (item.value <= 20)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.pureWhite.withValues(alpha: 0.94),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 6,
                    runSpacing: 4,
                    children: List.generate(
                      item.value,
                      (_) => Text(item.countingEmoji,
                          style: const TextStyle(fontSize: 24)),
                    ),
                  ),
                )
              else
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.pureWhite.withValues(alpha: 0.24),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          ...List.generate(
                            item.value ~/ 10,
                            (_) => Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.sunshineYellow,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                '10',
                                style: AppTextStyles.title(
                                    color: AppColors.deepForest),
                              ),
                            ),
                          ),
                          ...List.generate(
                            item.value % 10,
                            (_) => Text(item.countingEmoji,
                                style: const TextStyle(fontSize: 22)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${item.value ~/ 10} Tens + ${item.value % 10} Ones • ${AppStrings.numbersTensOnesHint}',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodySmall(
                            color: AppColors.pureWhite),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: JungleButton.sky(
                label: AppStrings.prevLabel,
                icon: Icons.chevron_left_rounded,
                onPressed: vm.selectedNumber > 1 ? vm.prevNumber : null,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 3,
              child: JungleButton(
                label: AppStrings.numberKnowButton(vm.selectedNumber),
                emoji: '⭐',
                onPressed: vm.markNumberLearned,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 2,
              child: JungleButton.coral(
                label: AppStrings.nextLabel,
                icon: Icons.chevron_right_rounded,
                onPressed: vm.selectedNumber < 100 ? vm.nextNumber : null,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: currentRange.$2 - currentRange.$1 + 1,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 5,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
          ),
          itemBuilder: (_, idx) {
            final numVal = currentRange.$1 + idx;
            final active = numVal == vm.selectedNumber;
            final learned = completedNumbers.contains(numVal);
            return GestureDetector(
              onTap: () => vm.selectNumber(numVal),
              child: Container(
                decoration: BoxDecoration(
                  color: active
                      ? AppColors.coralOrange
                      : (learned ? AppColors.mintSuccess : AppColors.pureWhite),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: active
                        ? AppColors.pureWhite
                        : (learned
                            ? AppColors.jungleGreen
                            : AppColors.coralOrange),
                    width: 2,
                  ),
                ),
                child: Center(
                  child: Text(
                    '$numVal',
                    style: AppTextStyles.title(
                      color:
                          active ? AppColors.pureWhite : AppColors.deepForest,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildTraceTab(NumbersViewModel vm, bool isHindi) {
    final suggestion = vm.traceSuggestion(isHindi: isHindi);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      child: Column(
        children: [
          SizedBox(
            height: 46,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 10,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final active = i == vm.traceDigit;
                return ChoiceChip(
                  label: Text('$i'),
                  selected: active,
                  selectedColor: AppColors.coralOrange,
                  labelStyle: AppTextStyles.title(
                      color: active ? AppColors.pureWhite : AppColors.textDark),
                  onSelected: (_) => vm.selectTraceDigit(i),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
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
                      : AppColors.coralOrange.withValues(alpha: 0.45),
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
          const SizedBox(height: 10),
          Expanded(
            child: JungleCard(
              padding: EdgeInsets.zero,
              borderColor: AppColors.coralOrange,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Stack(
                  children: [
                    Center(
                      child: Text(
                        '${vm.traceDigit}',
                        style: AppTextStyles.displayLarge(
                          color: AppColors.coralOrange.withValues(alpha: 0.18),
                        ).copyWith(fontSize: 180),
                      ),
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onPanStart: (d) => vm.startStroke(d.localPosition),
                      onPanUpdate: (d) => vm.updateStroke(d.localPosition),
                      child: CustomPaint(
                        painter: _NumTracePainter(strokes: vm.strokes),
                        size: Size.infinite,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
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
                  label: AppStrings.numbersFinishTrace,
                  emoji: '🎉',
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

  Widget _buildMathTab(NumbersViewModel vm) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      children: [
        JungleCard(
          gradient: AppColors.emeraldGradient,
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              Text(
                vm.isAddition
                    ? AppStrings.numbersAddTitle
                    : AppStrings.numbersSubTitle,
                textAlign: TextAlign.center,
                style: AppTextStyles.headline(color: AppColors.pureWhite),
              ),
              const SizedBox(height: 14),
              Text(
                '${vm.a}  ${vm.isAddition ? '+' : '−'}  ${vm.b}  =  ?',
                style: AppTextStyles.displayLarge(color: AppColors.pureWhite)
                    .copyWith(fontSize: 44),
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.pureWhite.withValues(alpha: 0.94),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: vm.isAddition
                    ? Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 10,
                        runSpacing: 8,
                        children: [
                          _MathVisualGroup(
                            count: vm.a,
                            emoji: '🍎',
                            badgeColor: AppColors.coralOrange,
                          ),
                          Text('+',
                              style: AppTextStyles.displayMedium(
                                  color: AppColors.deepForest)),
                          _MathVisualGroup(
                            count: vm.b,
                            emoji: '🍎',
                            badgeColor: AppColors.skyBlue,
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          Wrap(
                            alignment: WrapAlignment.center,
                            spacing: 6,
                            runSpacing: 6,
                            children: List.generate(vm.a, (i) {
                              final crossed = i >= (vm.a - vm.b);
                              return Opacity(
                                opacity: crossed ? 0.3 : 1.0,
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    const Text('🍌',
                                        style: TextStyle(fontSize: 28)),
                                    if (crossed)
                                      const Icon(Icons.close_rounded,
                                          color: AppColors.crimsonRed,
                                          size: 26),
                                  ],
                                ),
                              );
                            }),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Start with ${vm.a} 🍌, take away ${vm.b} 🍌!',
                            textAlign: TextAlign.center,
                            style: AppTextStyles.bodySmall(
                                color: AppColors.deepForest),
                          ),
                        ],
                      ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: vm.mathChoices.map((choice) {
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: JungleButton.sun(
                  label: '$choice',
                  height: 68,
                  onPressed: () => vm.answerMath(choice),
                ),
              ),
            );
          }).toList(),
        ),
        if (vm.pickedMath != null) ...[
          const SizedBox(height: 16),
          Text(
            vm.pickedMath == vm.mathAnswer
                ? AppStrings.numbersMathWin
                : AppStrings.numbersMathRetry,
            textAlign: TextAlign.center,
            style: AppTextStyles.headline(color: AppColors.deepForest),
          ),
        ],
      ],
    );
  }

  Widget _buildCountingGameTab(NumbersViewModel vm) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      children: [
        JungleCard(
          backgroundColor: AppColors.pureWhite,
          borderColor: AppColors.sunshineYellow,
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              Text(
                AppStrings.numbersCountPrompt(vm.countEmoji),
                textAlign: TextAlign.center,
                style: AppTextStyles.headline(color: AppColors.deepForest),
              ),
              const SizedBox(height: 18),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                runSpacing: 12,
                children: List.generate(
                  vm.countTarget,
                  (_) => Text(vm.countEmoji,
                      style: const TextStyle(fontSize: 42)),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: vm.countChoices.map((c) {
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: JungleButton.coral(
                  label: '$c',
                  height: 68,
                  onPressed: () => vm.answerCounting(c),
                ),
              ),
            );
          }).toList(),
        ),
        if (vm.pickedCount != null) ...[
          const SizedBox(height: 16),
          Text(
            vm.pickedCount == vm.countTarget
                ? AppStrings.numbersCountSuccess
                : AppStrings.numbersCountRetry,
            textAlign: TextAlign.center,
            style: AppTextStyles.headline(color: AppColors.deepForest),
          ),
        ],
      ],
    );
  }
}

class _MathVisualGroup extends StatelessWidget {
  final int count;
  final String emoji;
  final Color badgeColor;

  const _MathVisualGroup({
    required this.count,
    required this.emoji,
    required this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Wrap(
          spacing: 2,
          children: List.generate(
            count,
            (_) => Text(emoji, style: const TextStyle(fontSize: 24)),
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
          decoration: BoxDecoration(
            color: badgeColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            '$count',
            style: AppTextStyles.bodySmall(color: AppColors.pureWhite),
          ),
        ),
      ],
    );
  }
}

class _NumTracePainter extends CustomPainter {
  final List<List<Offset>> strokes;
  _NumTracePainter({required this.strokes});

  @override
  void paint(Canvas canvas, Size size) {
    // Handwriting guide lines (top, dashed middle, baseline)
    final guidePaint = Paint()
      ..color = AppColors.coralOrange.withValues(alpha: 0.24)
      ..strokeWidth = 1.6;
    final topY = size.height * 0.20;
    final midY = size.height * 0.50;
    final baseY = size.height * 0.80;
    canvas.drawLine(Offset(18, topY), Offset(size.width - 18, topY), guidePaint);
    canvas.drawLine(Offset(18, baseY), Offset(size.width - 18, baseY), guidePaint);

    double x = 18;
    while (x < size.width - 22) {
      canvas.drawLine(
        Offset(x, midY),
        Offset((x + 10).clamp(0, size.width - 18), midY),
        guidePaint,
      );
      x += 18;
    }

    if (strokes.isEmpty) {
      final startDot = Offset(size.width * 0.5, topY);
      canvas.drawCircle(
        startDot,
        11,
        Paint()..color = AppColors.coralOrange.withValues(alpha: 0.24),
      );
      canvas.drawCircle(
        startDot,
        5.5,
        Paint()..color = AppColors.coralOrange,
      );
    }

    final p = Paint()
      ..color = AppColors.coralOrange
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    final dotPaint = Paint()
      ..color = AppColors.coralOrange
      ..style = PaintingStyle.fill;

    for (final s in strokes) {
      if (s.isEmpty) continue;
      if (s.length == 1) {
        canvas.drawCircle(s.first, p.strokeWidth / 2, dotPaint);
        continue;
      }
      final path = Path()..moveTo(s.first.dx, s.first.dy);
      for (int i = 1; i < s.length; i++) {
        path.lineTo(s[i].dx, s[i].dy);
      }
      canvas.drawPath(path, p);
    }
  }

  @override
  bool shouldRepaint(covariant _NumTracePainter oldDelegate) => true;
}
