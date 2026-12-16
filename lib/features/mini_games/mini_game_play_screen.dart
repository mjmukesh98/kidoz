import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/confetti_overlay.dart';
import '../../core/widgets/jungle_background.dart';
import '../../core/widgets/jungle_button.dart';
import '../../core/widgets/jungle_card.dart';
import '../../core/widgets/jungle_top_bar.dart';
import '../../data/services/audio_service.dart';
import '../rewards/view_model/progress_view_model.dart';
import 'view_model/mini_game_view_model.dart';

class MiniGamePlayScreen extends StatelessWidget {
  final String gameId;
  const MiniGamePlayScreen({super.key, required this.gameId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => MiniGameViewModel(
        ctx.read<JungleAudioService>(),
        ctx.read<ProgressViewModel>(),
        gameId,
      ),
      child: Consumer<MiniGameViewModel>(
        builder: (context, vm, _) => Scaffold(
          body: Stack(
            children: [
              JungleBackground(
                child: Column(
                  children: [
                    JungleTopBar(
                      title: vm.info.title,
                      speakHint: vm.instruction,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: SizedBox(
                        width: double.infinity,
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          alignment: WrapAlignment.spaceBetween,
                          children: [
                            _PillChip(
                              text: AppStrings.gameLevelLabel(vm.level),
                              color: vm.info.color,
                            ),
                            if (gameId != 'memory_card' &&
                                gameId != 'drag_puzzle')
                              _PillChip(
                                text: AppStrings.gameRoundLabel(
                                    vm.round, MiniGameViewModel.totalRounds),
                                color: AppColors.skyBlue,
                              ),
                            _PillChip(
                              text: AppStrings.gameScoreLabel(vm.score),
                              color: AppColors.coralOrange,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: vm.levelComplete
                          ? _buildLevelCompleteView(context, vm)
                          : (gameId == 'memory_card'
                              ? _buildMemoryGameView(vm)
                              : (gameId == 'drag_puzzle'
                                  ? _buildDragPuzzleView(vm)
                                  : _buildQuestionGameView(vm))),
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

  Widget _buildQuestionGameView(MiniGameViewModel vm) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
      child: Column(
        children: [
          JungleCard(
            gradient: LinearGradient(
              colors: [vm.info.color.withValues(alpha: 0.9), vm.info.color],
            ),
            shadowColor: vm.info.shadowColor,
            padding: const EdgeInsets.all(16),
            onTap: vm.speakInstruction,
            child: Column(
              children: [
                Text(
                  vm.instruction,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.title(
                    color: vm.info.color == AppColors.sunshineYellow
                        ? AppColors.textDark
                        : AppColors.pureWhite,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  constraints: const BoxConstraints(maxHeight: 130),
                  padding:
                      const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
                  decoration: BoxDecoration(
                    color: AppColors.pureWhite.withValues(alpha: 0.94),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      vm.promptDisplay,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.displayLarge(
                          color: AppColors.deepForest),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (vm.feedbackMessage.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                vm.feedbackMessage,
                textAlign: TextAlign.center,
                style: AppTextStyles.headline(color: AppColors.deepForest),
              ),
            ),
          Expanded(
            child: ListView.separated(
              itemCount: vm.options.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (_, i) {
                final opt = vm.options[i];
                final isLightColor = opt.color == null ||
                    opt.label == 'White' ||
                    opt.label == 'Yellow';
                final isWhiteOption = opt.label == 'White';
                return JungleCard(
                  backgroundColor: opt.color ?? AppColors.pureWhite,
                  borderColor:
                      isWhiteOption ? AppColors.cloudGrey : vm.info.color,
                  onTap: () => vm.onOptionTap(i),
                  child: Row(
                    children: [
                      Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          color: isWhiteOption
                              ? AppColors.periwinkleTint
                              : AppColors.pureWhite.withValues(alpha: 0.94),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: AppColors.deepForest.withValues(alpha: 0.14),
                            width: 1.5,
                          ),
                        ),
                        child: Center(
                          child: Text(opt.emoji,
                              style: const TextStyle(fontSize: 32)),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          opt.label,
                          style: AppTextStyles.headline(
                            color: isLightColor
                                ? AppColors.deepForest
                                : AppColors.pureWhite,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.pureWhite.withValues(alpha: 0.9),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.touch_app_rounded,
                            color: AppColors.jungleGreen, size: 22),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMemoryGameView(MiniGameViewModel vm) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
      child: Column(
        children: [
          Text(vm.instruction,
              textAlign: TextAlign.center,
              style: AppTextStyles.title(color: AppColors.deepForest)),
          const SizedBox(height: 14),
          Expanded(
            child: GridView.builder(
              itemCount: vm.memoryCards.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
              ),
              itemBuilder: (_, idx) {
                final isMatched = vm.matchedIndices.contains(idx);
                final isFlipped = vm.flippedIndices.contains(idx) || isMatched;

                return GestureDetector(
                  onTap: () => vm.onMemoryCardTap(idx),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 240),
                    decoration: BoxDecoration(
                      gradient: isFlipped ? null : AppColors.emeraldGradient,
                      color: isMatched
                          ? AppColors.mintSuccess
                          : (isFlipped ? AppColors.pureWhite : null),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: isMatched
                            ? AppColors.jungleGreen
                            : AppColors.pureWhite,
                        width: 2.5,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: AppColors.softShadow,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Text(
                        isFlipped ? vm.memoryCards[idx] : '🌴',
                        style: TextStyle(fontSize: isFlipped ? 42 : 32),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDragPuzzleView(MiniGameViewModel vm) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
      child: Column(
        children: [
          Text(vm.instruction,
              textAlign: TextAlign.center,
              style: AppTextStyles.title(color: AppColors.deepForest)),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: vm.puzzlePieces.map((piece) {
              if (vm.placedPieces.contains(piece.id)) {
                return const SizedBox(
                  width: 72,
                  height: 72,
                  child: Center(
                      child: Text('✅', style: TextStyle(fontSize: 30))),
                );
              }
              final tile = Container(
                width: 76,
                height: 76,
                decoration: BoxDecoration(
                  color: AppColors.pureWhite,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.jungleGreen, width: 2.5),
                  boxShadow: const [
                    BoxShadow(
                        color: AppColors.softShadow,
                        blurRadius: 8,
                        offset: Offset(0, 4)),
                  ],
                ),
                child: Center(
                  child:
                      Text(piece.emoji, style: const TextStyle(fontSize: 38)),
                ),
              );
              return Draggable<int>(
                data: piece.id,
                feedback: Material(color: AppColors.transparent, child: tile),
                childWhenDragging: Opacity(opacity: 0.3, child: tile),
                child: tile,
              );
            }).toList(),
          ),
          const SizedBox(height: 22),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              mainAxisSpacing: 14,
              crossAxisSpacing: 14,
              childAspectRatio: 1.15,
              children: List.generate(4, (slotId) {
                final piece =
                    vm.puzzlePieces.firstWhere((p) => p.id == slotId);
                final placed = vm.placedPieces.contains(slotId);
                return DragTarget<int>(
                  onAcceptWithDetails: (d) => vm.onPuzzleDrop(d.data, slotId),
                  builder: (_, cand, _) {
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        color: placed
                            ? AppColors.mintSuccess
                            : (cand.isNotEmpty
                                ? AppColors.warmCream
                                : AppColors.pureWhite.withValues(alpha: 0.9)),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: placed
                              ? AppColors.jungleGreen
                              : AppColors.skyBlue,
                          width: 2.5,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            placed ? piece.emoji : '❓',
                            style: const TextStyle(fontSize: 40),
                          ),
                          const SizedBox(height: 6),
                          Text(piece.label, style: AppTextStyles.title()),
                        ],
                      ),
                    );
                  },
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLevelCompleteView(BuildContext context, MiniGameViewModel vm) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: JungleCard(
          gradient: AppColors.sunGradient,
          shadowColor: AppColors.sunshineYellowDark,
          padding: const EdgeInsets.all(26),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🏆', style: TextStyle(fontSize: 68)),
              const SizedBox(height: 10),
              Text(
                AppStrings.gameLevelComplete(vm.level),
                textAlign: TextAlign.center,
                style: AppTextStyles.displayMedium(color: AppColors.deepForest),
              ),
              const SizedBox(height: 6),
              Text(
                AppStrings.gameSummaryLine(vm.score),
                textAlign: TextAlign.center,
                style: AppTextStyles.headline(color: AppColors.textDark),
              ),
              const SizedBox(height: 22),
              JungleButton(
                width: double.infinity,
                label: AppStrings.gameNextLevel(vm.level),
                emoji: '🚀',
                onPressed: vm.startNextLevel,
              ),
              const SizedBox(height: 12),
              JungleButton.sky(
                width: double.infinity,
                label: AppStrings.gameBackToArcade,
                emoji: '🎮',
                onPressed: () => context.pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PillChip extends StatelessWidget {
  final String text;
  final Color color;

  const _PillChip({required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.pureWhite,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color, width: 2),
      ),
      child: Text(text, style: AppTextStyles.title(color: AppColors.deepForest)),
    );
  }
}
