import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/jungle_app_logo.dart';
import '../../core/widgets/jungle_background.dart';
import '../../core/widgets/star_progress_bar.dart';
import '../../data/services/audio_service.dart';
import '../profiles/view_model/profiles_view_model.dart';
import '../settings/view_model/settings_view_model.dart';
import 'view_model/splash_view_model.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _logoController;
  late final SplashViewModel _viewModel;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
    _viewModel = SplashViewModel();
    _viewModel.addListener(_onProgressChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _viewModel.start(
        context.read<SettingsViewModel>(),
        context.read<JungleAudioService>(),
      );
    });
  }

  void _onProgressChanged() {
    if (_viewModel.isCompleted && !_navigated && mounted) {
      _navigated = true;
      final done = context.read<ProfilesViewModel>().onboardingDone;
      context.go(done ? '/home' : '/onboarding');
    }
  }

  @override
  void dispose() {
    _viewModel.removeListener(_onProgressChanged);
    _viewModel.dispose();
    _logoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _viewModel,
      child: Scaffold(
        body: JungleBackground(
          skyColors: AppColors.splashSkyColors,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ScaleTransition(
                    scale: CurvedAnimation(
                      parent: _logoController,
                      curve: Curves.elasticOut,
                    ),
                    child: const JungleAppLogo(
                      size: 164,
                      showWordmark: true,
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: 220,
                    child: Consumer<SplashViewModel>(
                      builder: (_, vm, _) => Column(
                        children: [
                          StarProgressBar(
                            progress: vm.loadProgress,
                            fillColor: AppColors.sunshineYellow,
                            height: 18,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            AppStrings.splashLoading,
                            style: AppTextStyles.bodySmall(
                                color: AppColors.deepForest),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
