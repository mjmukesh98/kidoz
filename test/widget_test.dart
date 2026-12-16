import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:jungle_juniors/core/constants/app_strings.dart';
import 'package:jungle_juniors/core/constants/learning_content_data.dart';
import 'package:jungle_juniors/core/theme/app_theme.dart';
import 'package:jungle_juniors/core/widgets/jungle_app_logo.dart';
import 'package:jungle_juniors/data/models/animal_item.dart';
import 'package:jungle_juniors/data/models/app_settings.dart';
import 'package:jungle_juniors/data/models/hindi_item.dart';
import 'package:jungle_juniors/data/repositories/profile_repository.dart';
import 'package:jungle_juniors/data/repositories/progress_repository.dart';
import 'package:jungle_juniors/data/repositories/settings_repository.dart';
import 'package:jungle_juniors/data/services/audio_service.dart';
import 'package:jungle_juniors/data/services/local_storage_service.dart';
import 'package:jungle_juniors/features/adventure_map/adventure_map_screen.dart';
import 'package:jungle_juniors/features/alphabet/alphabet_module_screen.dart';
import 'package:jungle_juniors/features/alphabet/view_model/alphabet_view_model.dart';
import 'package:jungle_juniors/features/animals/animals_module_screen.dart';
import 'package:jungle_juniors/features/animals/view_model/animals_view_model.dart';
import 'package:jungle_juniors/features/category_hub/category_explorer_screen.dart';
import 'package:jungle_juniors/features/category_hub/drawing_studio_screen.dart';
import 'package:jungle_juniors/features/colors_shapes/colors_shapes_screen.dart';
import 'package:jungle_juniors/features/hindi/hindi_module_screen.dart';
import 'package:jungle_juniors/features/hindi/view_model/hindi_view_model.dart';
import 'package:jungle_juniors/features/home/home_dashboard_screen.dart';
import 'package:jungle_juniors/features/mini_games/mini_games_hub_screen.dart';
import 'package:jungle_juniors/features/mini_games/view_model/mini_game_view_model.dart';
import 'package:jungle_juniors/features/numbers/numbers_module_screen.dart';
import 'package:jungle_juniors/features/numbers/view_model/numbers_view_model.dart';
import 'package:jungle_juniors/features/profiles/view_model/profiles_view_model.dart';
import 'package:jungle_juniors/features/rewards/rewards_screen.dart';
import 'package:jungle_juniors/features/rewards/view_model/progress_view_model.dart';
import 'package:jungle_juniors/features/settings/settings_screen.dart';
import 'package:jungle_juniors/features/settings/view_model/settings_view_model.dart';

Widget _wrapWithProviders(
  Widget child, {
  bool startHindi = false,
}) {
  final storage = LocalStorageService();
  final audio = JungleAudioService(enablePlatformPlugins: false);
  final settingsRepo = SettingsRepository(storage);
  if (startHindi) {
    settingsRepo.saveSettings(const AppSettings(language: 'Hindi (हिन्दी)'));
  }

  return MultiProvider(
    providers: [
      Provider<LocalStorageService>.value(value: storage),
      Provider<JungleAudioService>.value(value: audio),
      Provider<ProfileRepository>(create: (_) => ProfileRepository(storage)),
      Provider<ProgressRepository>(create: (_) => ProgressRepository(storage)),
      Provider<SettingsRepository>.value(value: settingsRepo),
      ChangeNotifierProvider<SettingsViewModel>(
        create: (_) => SettingsViewModel(settingsRepo, audio),
      ),
      ChangeNotifierProvider<ProfilesViewModel>(
        create: (ctx) => ProfilesViewModel(ctx.read<ProfileRepository>()),
      ),
      ChangeNotifierProvider<ProgressViewModel>(
        create: (ctx) => ProgressViewModel(
          ctx.read<ProgressRepository>(),
          ctx.read<ProfilesViewModel>().profile.id,
        ),
      ),
    ],
    child: MaterialApp(
      theme: AppTheme.jungleTheme,
      home: child,
    ),
  );
}

void main() {
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  test('Educational dataset completeness checks including Hindi & 2 languages', () {
    expect(AppStrings.supportedLanguages, ['English', 'Hindi (हिन्दी)']);
    expect(LearningContentData.homeCategories.length, 18);
    expect(LearningContentData.alphabetItems.length, 26);
    expect(LearningContentData.colorsList.length, 10);
    expect(LearningContentData.shapesList.length, 8);
    expect(LearningContentData.adventureZones.length, 8);
    expect(MiniGamesHubScreen.games.length, 10);
    expect(LearningContentData.numberToWords(100), 'One Hundred');
    expect(LearningContentData.numberToWords(42), 'Forty-Two');
    expect(LearningContentData.hindiItems.length, greaterThanOrEqualTo(40));
    expect(LearningContentData.numberToHindi(1), ('१', 'एक', 'Ek'));
    expect(LearningContentData.alphabetHindiHints['A'], ('सेब', 'Seb'));
  });

  test('ProgressViewModel starts from scratch at zero and unlocks badges cleanly', () async {
    final storage = LocalStorageService();
    final repo = ProgressRepository(storage);
    final vm = ProgressViewModel(repo, 'test_kid');

    expect(vm.progress.stars, 0);
    expect(vm.progress.diamonds, 0);
    expect(vm.progress.streakDays, 0);
    expect(vm.progress.dailyLessonsCompleted, 0);
    expect(vm.progress.totalLessonsCompleted, 0);
    expect(vm.progress.completedLetters, isEmpty);
    expect(vm.progress.completedNumbers, isEmpty);
    expect(vm.progress.categoryProgress, isEmpty);
    expect(vm.progress.unlockedBadges, isEmpty);
    expect(vm.progress.zoneLevelStars, isEmpty);
    expect(vm.progress.overallCategoryProgress(18), 0.0);
    expect(vm.progress.averageQuizScore, 0.0);

    await vm.completeLesson(
      categoryId: 'alphabet',
      earnedStars: 25,
      completedLetter: 'C',
    );
    expect(vm.progress.stars, 25);
    expect(vm.progress.streakDays, 1);
    expect(vm.progress.dailyLessonsCompleted, 1);
    expect(vm.progress.completedLetters, contains('C'));
    expect(vm.progress.unlockedBadges, containsAll(['first_step', 'star_collector']));
    expect(vm.progress.overallCategoryProgress(18), greaterThan(0.0));

    await vm.resetProgress();
    expect(vm.progress.stars, 0);
    expect(vm.progress.streakDays, 0);
    expect(vm.progress.unlockedBadges, isEmpty);
    expect(vm.progress.completedLetters, isEmpty);
  });

  test('AlphabetViewModel syncs Match and Missing tabs to selected 6th letter F', () {
    final storage = LocalStorageService();
    final progressVm = ProgressViewModel(ProgressRepository(storage), 'kid');
    final audio = JungleAudioService(enablePlatformPlugins: false);
    final vm = AlphabetViewModel(audio, progressVm);

    // Selecting the 6th letter ('F', index 5) must start Missing & Match at 'F', not 'A'
    vm.selectLetter(5);
    expect(vm.currentItem.letter, 'F');
    expect(vm.quizTarget.letter, 'F');
    expect(vm.missingStartIdx, 5);
    expect(vm.items[vm.missingStartIdx].letter, 'F');

    vm.nextLetter();
    expect(vm.currentItem.letter, 'G');
    expect(vm.quizTarget.letter, 'G');
    expect(vm.missingStartIdx, 6);

    vm.prevLetter();
    expect(vm.currentItem.letter, 'F');
    expect(vm.missingStartIdx, 5);
    vm.dispose();
  });

  test('NumbersViewModel syncs Trace and Count tabs to selected number 6', () {
    final storage = LocalStorageService();
    final progressVm = ProgressViewModel(ProgressRepository(storage), 'kid');
    final audio = JungleAudioService(enablePlatformPlugins: false);
    final vm = NumbersViewModel(audio, progressVm);

    vm.selectNumber(6);
    expect(vm.selectedNumber, 6);
    expect(vm.traceDigit, 6);
    expect(vm.countTarget, 6);

    vm.nextNumber();
    expect(vm.selectedNumber, 7);
    expect(vm.traceDigit, 7);
    expect(vm.countTarget, 7);
    vm.dispose();
  });

  test('AnimalsViewModel credits Birds progress and MiniGameViewModel maps categories', () async {
    final storage = LocalStorageService();
    final progressVm = ProgressViewModel(ProgressRepository(storage), 'kid');
    final audio = JungleAudioService(enablePlatformPlugins: false);

    final animalsVm = AnimalsViewModel(audio, progressVm, initialGroup: 'birds');
    final bird = animalsVm.filteredAnimals.firstWhere((a) => a.group == AnimalGroup.birds);
    await animalsVm.onAnimalTap(bird);
    expect((progressVm.progress.categoryProgress['birds'] ?? 0.0), greaterThan(0.0));
    animalsVm.dispose();

    final gameVm = MiniGameViewModel(audio, progressVm, 'drag_puzzle');
    for (int id = 0; id < 4; id++) {
      await gameVm.onPuzzleDrop(id, id);
    }
    await Future<void>.delayed(const Duration(milliseconds: 520));
    expect((progressVm.progress.categoryProgress['puzzles'] ?? 0.0), greaterThan(0.0));
    expect(progressVm.progress.gameHighScores['drag_puzzle'], greaterThan(0));
    gameVm.dispose();
  });

  test('ProfilesViewModel updates single explorer profile', () async {
    final storage = LocalStorageService();
    final repo = ProfileRepository(storage);
    final vm = ProfilesViewModel(repo);

    expect(vm.profile.name, AppStrings.defaultExplorerName);
    await vm.updateProfile(
      name: 'Leo',
      avatarId: 'monkey',
      ageGroup: AppStrings.ageGroups[2],
    );
    expect(vm.profile.name, 'Leo');
    expect(vm.profile.avatarId, 'monkey');
    expect(vm.profile.ageGroup, AppStrings.ageGroups[2]);
    expect(repo.loadProfile().name, 'Leo');
  });

  test('HindiViewModel switches groups, syncs quiz target, awards stars, and disposes cleanly', () async {
    final storage = LocalStorageService();
    final progressVm = ProgressViewModel(ProgressRepository(storage), 'kid');
    final audio = JungleAudioService(enablePlatformPlugins: false);
    final vm = HindiViewModel(audio, progressVm);

    expect(vm.selectedGroup, HindiGroup.swar);
    expect(vm.currentItem.symbol, 'अ');
    vm.selectIndex(2);
    expect(vm.quizTarget.symbol, vm.currentItem.symbol);

    final starsBefore = progressVm.progress.stars;
    await vm.markLearned();
    expect(progressVm.progress.stars, starsBefore + 3);
    expect(vm.isSymbolLearned(vm.currentItem.symbol), isTrue);
    expect(progressVm.progress.completedHindiSymbols, contains(vm.currentItem.symbol));

    vm.selectGroup(HindiGroup.ginti);
    expect(vm.currentItem.symbol, '१');
    vm.dispose();
  });

  test('SettingsViewModel restricts to English/Hindi and toggles cleanly', () async {
    final storage = LocalStorageService();
    final settingsRepo = SettingsRepository(storage);
    await settingsRepo.saveSettings(const AppSettings(language: 'Spanish'));
    final audio = JungleAudioService(enablePlatformPlugins: false);
    final settingsVm = SettingsViewModel(settingsRepo, audio);

    expect(settingsVm.settings.language, 'English');
    expect(settingsVm.isHindiMode, isFalse);
    await settingsVm.toggleHindiQuick();
    expect(settingsVm.isHindiMode, isTrue);
    expect(settingsVm.settings.language, 'Hindi (हिन्दी)');
    await settingsVm.toggleHindiQuick();
    expect(settingsVm.isHindiMode, isFalse);
    expect(settingsVm.settings.language, 'English');
  });

  testWidgets('HomeDashboardScreen renders without overflow on 360x640 in English and Hindi',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(_wrapWithProviders(const HomeDashboardScreen()));
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(JungleAppLogo), findsOneWidget);
    expect(find.text(AppStrings.homeWelcome), findsOneWidget);
    expect(find.text(AppStrings.voiceToggleEn), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.text(AppStrings.voiceToggleEn));
    await tester.pump(const Duration(milliseconds: 250));
    expect(find.text(AppStrings.homeWelcomeHi), findsOneWidget);
    expect(find.text(AppStrings.voiceToggleHi), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Scroll down through all 18 Learning Worlds in Hindi mode to confirm zero grid overflows
    await tester.fling(find.byType(CustomScrollView), const Offset(0, -1200), 1000);
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Alphabet, Numbers, Hindi, Colors, Animals, Arcade, Rewards, Settings have zero overflow on 360x640',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    // AlphabetModuleScreen + selecting 6th letter F and checking Missing tab
    await tester.pumpWidget(_wrapWithProviders(const AlphabetModuleScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text('F'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text(AppStrings.alphabetTabMissing));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('F'), findsWidgets);
    expect(tester.takeException(), isNull);

    // NumbersModuleScreen + selecting 6 and checking Count tab
    await tester.pumpWidget(_wrapWithProviders(const NumbersModuleScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.ensureVisible(find.text('6'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text('6'));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text(AppStrings.numbersTabCount));
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull);

    // HindiModuleScreen
    await tester.pumpWidget(_wrapWithProviders(const HindiModuleScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text(AppStrings.hindiTitle), findsOneWidget);
    expect(find.text(AppStrings.hindiListenBtn), findsOneWidget);
    expect(tester.takeException(), isNull);

    // ColorsShapesScreen (all 4 tabs)
    await tester.pumpWidget(_wrapWithProviders(const ColorsShapesScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text(AppStrings.shapesTab));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text(AppStrings.dragDropTab));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text(AppStrings.quizTab));
    await tester.pump(const Duration(milliseconds: 300));
    expect(tester.takeException(), isNull);

    // AnimalsModuleScreen
    await tester.pumpWidget(_wrapWithProviders(const AnimalsModuleScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.takeException(), isNull);

    // MiniGamesHubScreen (English + Hindi)
    await tester.pumpWidget(_wrapWithProviders(const MiniGamesHubScreen(), startHindi: true));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.takeException(), isNull);

    // RewardsScreen (zero pre-earned badges) & SettingsScreen (Hindi) & CategoryExplorerScreen
    await tester.pumpWidget(_wrapWithProviders(const RewardsScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('✅'), findsNothing);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(_wrapWithProviders(const SettingsScreen(), startHindi: true));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(_wrapWithProviders(const CategoryExplorerScreen(topicId: 'fruits_vegetables')));
    await tester.pump(const Duration(milliseconds: 100));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Horizontal tracing does not switch tabs in Alphabet and Numbers',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    // Alphabet Trace tab: horizontal drag must draw strokes without switching away from Trace
    await tester.pumpWidget(_wrapWithProviders(const AlphabetModuleScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text(AppStrings.alphabetTabTrace));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text(AppStrings.alphabetTraceFinish), findsOneWidget);

    final traceRect = tester.getRect(find.byType(TabBarView));
    await tester.dragFrom(traceRect.centerLeft + const Offset(40, 0), const Offset(200, 0));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text(AppStrings.alphabetTraceFinish), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Numbers Trace tab: horizontal drag must draw strokes without switching away from Trace
    await tester.pumpWidget(_wrapWithProviders(const NumbersModuleScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text(AppStrings.numbersTabTrace));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text(AppStrings.numbersFinishTrace), findsOneWidget);

    final numTraceRect = tester.getRect(find.byType(TabBarView));
    await tester.dragFrom(numTraceRect.centerLeft + const Offset(40, 0), const Offset(-180, 0));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text(AppStrings.numbersFinishTrace), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('Trace suggestions validate short taps and guide A-Z / 0-9 plus audio lifecycle', () async {
    final storage = LocalStorageService();
    final progressVm = ProgressViewModel(ProgressRepository(storage), 'kid');
    final audio = JungleAudioService(enablePlatformPlugins: false);

    // Background / foreground lifecycle tracking
    expect(audio.isInBackground, isFalse);
    await audio.onAppBackground();
    expect(audio.isInBackground, isTrue);
    await audio.onAppForeground();
    expect(audio.isInBackground, isFalse);

    // Alphabet tracing suggestions & minimum stroke validation
    final alphaVm = AlphabetViewModel(audio, progressVm);
    expect(alphaVm.traceSuggestion(), LearningContentData.letterTraceGuide('A'));
    expect(alphaVm.traceSuggestion(isHindi: true), LearningContentData.letterTraceGuide('A', isHindi: true));
    alphaVm.startStroke(const Offset(10, 10));
    alphaVm.updateStroke(const Offset(20, 10));
    expect(alphaVm.isTraceReady, isFalse);
    expect(await alphaVm.completeTracing(), isFalse);
    expect(progressVm.progress.stars, 0);

    alphaVm.updateStroke(const Offset(150, 10));
    alphaVm.updateStroke(const Offset(150, 140));
    expect(alphaVm.isTraceReady, isTrue);
    expect(await alphaVm.completeTracing(), isTrue);
    expect(progressVm.progress.stars, 4);
    alphaVm.dispose();

    // Numbers tracing suggestions & validation
    final numVm = NumbersViewModel(audio, progressVm);
    expect(numVm.traceSuggestion(), LearningContentData.numberTraceGuide(1));
    numVm.startStroke(const Offset(0, 0));
    numVm.updateStroke(const Offset(15, 0));
    expect(await numVm.completeTracing(), isFalse);
    numVm.updateStroke(const Offset(0, 140));
    expect(await numVm.completeTracing(), isTrue);
    numVm.dispose();
  });

  testWidgets('AdventureMap bottom sheet and DrawingStudio stay clear of device nav bar',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(360, 640);
    tester.view.devicePixelRatio = 1.0;
    tester.view.padding = const FakeViewPadding(bottom: 48, top: 24);
    addTearDown(tester.view.reset);

    // AdventureMap bottom sheet respects bottom device nav bar padding
    await tester.pumpWidget(_wrapWithProviders(const AdventureMapScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.text('Alphabet Forest'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    final enterBtnFinder = find.text(AppStrings.enterZoneButton('Alphabet Forest'));
    expect(enterBtnFinder, findsOneWidget);
    final enterRect = tester.getRect(enterBtnFinder);
    expect(enterRect.bottom, lessThanOrEqualTo(640 - 48));
    expect(tester.takeException(), isNull);

    // DrawingStudioScreen shows hint strip and keeps Save Art above nav bar
    await tester.pumpWidget(_wrapWithProviders(const DrawingStudioScreen()));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text(AppStrings.drawingCanvasHint), findsOneWidget);
    final saveRect = tester.getRect(find.text(AppStrings.drawingSaveBtn));
    expect(saveRect.bottom, lessThanOrEqualTo(640 - 48));
    expect(tester.takeException(), isNull);
  });
}
