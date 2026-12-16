import 'package:flutter/material.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/services/audio_service.dart';

class OnboardingSlide {
  final String title;
  final String subtitle;
  final String speciesId;
  final String badgeEmoji;
  final Color accentColor;
  final List<Color> skyColors;

  const OnboardingSlide({
    required this.title,
    required this.subtitle,
    required this.speciesId,
    required this.badgeEmoji,
    required this.accentColor,
    required this.skyColors,
  });
}

class OnboardingViewModel extends ChangeNotifier {
  final JungleAudioService _audio;
  int _pageIndex = 0;

  OnboardingViewModel(this._audio);

  int get pageIndex => _pageIndex;
  bool get isLastPage => _pageIndex == slides.length - 1;
  OnboardingSlide get currentSlide => slides[_pageIndex];

  static const List<OnboardingSlide> slides = [
    OnboardingSlide(
      title: AppStrings.onboardingSlide1Title,
      subtitle: AppStrings.onboardingSlide1Subtitle,
      speciesId: 'lion',
      badgeEmoji: '🌴',
      accentColor: AppColors.jungleGreen,
      skyColors: AppColors.onboardingSky1,
    ),
    OnboardingSlide(
      title: AppStrings.onboardingSlide2Title,
      subtitle: AppStrings.onboardingSlide2Subtitle,
      speciesId: 'parrot',
      badgeEmoji: '🎮',
      accentColor: AppColors.coralOrange,
      skyColors: AppColors.onboardingSky2,
    ),
    OnboardingSlide(
      title: AppStrings.onboardingSlide3Title,
      subtitle: AppStrings.onboardingSlide3Subtitle,
      speciesId: 'elephant',
      badgeEmoji: '🏆',
      accentColor: AppColors.skyBlue,
      skyColors: AppColors.onboardingSky3,
    ),
  ];

  void onPageChanged(int index) {
    _pageIndex = index;
    notifyListeners();
    _audio.speak(slides[index].title);
  }

  @override
  void dispose() {
    _audio.clearScreenAudio();
    super.dispose();
  }
}
