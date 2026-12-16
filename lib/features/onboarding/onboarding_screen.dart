import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/jungle_app_logo.dart';
import '../../core/widgets/jungle_background.dart';
import '../../core/widgets/jungle_button.dart';
import '../../core/widgets/jungle_mascot.dart';
import '../../data/services/audio_service.dart';
import '../profiles/view_model/profiles_view_model.dart';
import 'view_model/onboarding_view_model.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _finishOnboarding() async {
    await context.read<ProfilesViewModel>().completeOnboarding();
    if (mounted) context.go('/profiles');
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => OnboardingViewModel(ctx.read<JungleAudioService>()),
      child: Consumer<OnboardingViewModel>(
        builder: (context, vm, _) {
          final slide = vm.currentSlide;
          return Scaffold(
            body: JungleBackground(
              skyColors: slide.skyColors,
              child: SafeArea(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const JungleAppLogo(size: 38, animate: false),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 6),
                                decoration: BoxDecoration(
                                  color: AppColors.pureWhite
                                      .withValues(alpha: 0.85),
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: Text(
                                  '${vm.pageIndex + 1} / ${OnboardingViewModel.slides.length}',
                                  style: AppTextStyles.title(
                                      color: AppColors.deepForest),
                                ),
                              ),
                            ],
                          ),
                          TextButton(
                            onPressed: () {
                              context.read<JungleAudioService>().playClick();
                              _finishOnboarding();
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color:
                                    AppColors.pureWhite.withValues(alpha: 0.9),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                AppStrings.skipLabel,
                                style: AppTextStyles.title(
                                    color: AppColors.coralOrangeDark),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: OnboardingViewModel.slides.length,
                        onPageChanged: vm.onPageChanged,
                        itemBuilder: (_, i) {
                          final item = OnboardingViewModel.slides[i];
                          return LayoutBuilder(
                            builder: (context, constraints) =>
                                SingleChildScrollView(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 24),
                              child: ConstrainedBox(
                                constraints: BoxConstraints(
                                  minHeight: constraints.maxHeight,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        Container(
                                          width: 210,
                                          height: 210,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            gradient: RadialGradient(
                                              colors: [
                                                AppColors.pureWhite,
                                                item.accentColor
                                                    .withValues(alpha: 0.25),
                                              ],
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: item.accentColor
                                                    .withValues(alpha: 0.28),
                                                blurRadius: 28,
                                                offset: const Offset(0, 12),
                                              ),
                                            ],
                                          ),
                                        ),
                                        JungleMascot(
                                          speciesId: item.speciesId,
                                          size: 165,
                                        ),
                                        Positioned(
                                          top: 8,
                                          right: 8,
                                          child: Container(
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              color: AppColors.sunshineYellow,
                                              shape: BoxShape.circle,
                                              border: Border.all(
                                                  color: AppColors.pureWhite,
                                                  width: 3),
                                            ),
                                            child: Text(item.badgeEmoji,
                                                style: const TextStyle(
                                                    fontSize: 22)),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 20),
                                    Container(
                                      padding: const EdgeInsets.all(20),
                                      decoration: BoxDecoration(
                                        color: AppColors.pureWhite
                                            .withValues(alpha: 0.94),
                                        borderRadius: BorderRadius.circular(28),
                                        border: Border.all(
                                            color: item.accentColor
                                                .withValues(alpha: 0.4),
                                            width: 2.5),
                                        boxShadow: [
                                          BoxShadow(
                                            color: item.accentColor
                                                .withValues(alpha: 0.18),
                                            blurRadius: 20,
                                            offset: const Offset(0, 10),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        children: [
                                          Text(
                                            item.title,
                                            textAlign: TextAlign.center,
                                            style: AppTextStyles.displayMedium(
                                                color: AppColors.deepForest),
                                          ),
                                          const SizedBox(height: 10),
                                          Text(
                                            item.subtitle,
                                            textAlign: TextAlign.center,
                                            style: AppTextStyles.body(
                                                color: AppColors.textMuted),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 10, 24, 24),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                                OnboardingViewModel.slides.length, (i) {
                              final active = i == vm.pageIndex;
                              return AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                margin:
                                    const EdgeInsets.symmetric(horizontal: 5),
                                width: active ? 28 : 11,
                                height: 11,
                                decoration: BoxDecoration(
                                  color: active
                                      ? AppColors.jungleGreen
                                      : AppColors.pureWhite
                                          .withValues(alpha: 0.8),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                      color: AppColors.deepForest
                                          .withValues(alpha: 0.25)),
                                ),
                              );
                            }),
                          ),
                          const SizedBox(height: 20),
                          JungleButton(
                            width: double.infinity,
                            label: vm.isLastPage
                                ? AppStrings.onboardingStart
                                : AppStrings.onboardingNext,
                            emoji: vm.isLastPage ? '🚀' : '➡️',
                            onPressed: () {
                              if (!vm.isLastPage) {
                                _pageController.nextPage(
                                  duration: const Duration(milliseconds: 350),
                                  curve: Curves.easeOutCubic,
                                );
                              } else {
                                _finishOnboarding();
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
