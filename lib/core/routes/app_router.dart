import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/adventure_map/adventure_map_screen.dart';
import '../../features/alphabet/alphabet_module_screen.dart';
import '../../features/animals/animals_module_screen.dart';
import '../../features/category_hub/category_explorer_screen.dart';
import '../../features/category_hub/drawing_studio_screen.dart';
import '../../features/colors_shapes/colors_shapes_screen.dart';
import '../../features/hindi/hindi_module_screen.dart';
import '../../features/home/home_dashboard_screen.dart';
import '../../features/mini_games/mini_game_play_screen.dart';
import '../../features/mini_games/mini_games_hub_screen.dart';
import '../../features/numbers/numbers_module_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/onboarding/splash_screen.dart';
import '../../features/profiles/profile_selection_screen.dart';
import '../../features/rewards/rewards_screen.dart';
import '../../features/settings/settings_screen.dart';

CustomTransitionPage<void> _junglePage(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curved,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.96, end: 1.0).animate(curved),
          child: child,
        ),
      );
    },
  );
}

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      pageBuilder: (context, state) => _junglePage(state, const SplashScreen()),
    ),
    GoRoute(
      path: '/onboarding',
      pageBuilder: (context, state) =>
          _junglePage(state, const OnboardingScreen()),
    ),
    GoRoute(
      path: '/profiles',
      pageBuilder: (context, state) =>
          _junglePage(state, const ProfileSelectionScreen()),
    ),
    GoRoute(
      path: '/home',
      pageBuilder: (context, state) =>
          _junglePage(state, const HomeDashboardScreen()),
    ),
    GoRoute(
      path: '/adventure-map',
      pageBuilder: (context, state) =>
          _junglePage(state, const AdventureMapScreen()),
    ),
    GoRoute(
      path: '/alphabet',
      pageBuilder: (context, state) =>
          _junglePage(state, const AlphabetModuleScreen()),
    ),
    GoRoute(
      path: '/numbers',
      pageBuilder: (context, state) =>
          _junglePage(state, const NumbersModuleScreen()),
    ),
    GoRoute(
      path: '/hindi',
      pageBuilder: (context, state) =>
          _junglePage(state, const HindiModuleScreen()),
    ),
    GoRoute(
      path: '/colors-shapes',
      pageBuilder: (context, state) {
        final tabStr = state.uri.queryParameters['tab'] ?? '0';
        final tab = int.tryParse(tabStr) ?? 0;
        return _junglePage(state, ColorsShapesScreen(initialTab: tab));
      },
    ),
    GoRoute(
      path: '/animals',
      pageBuilder: (context, state) {
        final group = state.uri.queryParameters['group'];
        return _junglePage(state, AnimalsModuleScreen(initialGroup: group));
      },
    ),
    GoRoute(
      path: '/explore/:topicId',
      pageBuilder: (context, state) {
        final topicId = state.pathParameters['topicId'] ?? 'fruits_vegetables';
        return _junglePage(state, CategoryExplorerScreen(topicId: topicId));
      },
    ),
    GoRoute(
      path: '/drawing',
      pageBuilder: (context, state) =>
          _junglePage(state, const DrawingStudioScreen()),
    ),
    GoRoute(
      path: '/mini-games',
      pageBuilder: (context, state) =>
          _junglePage(state, const MiniGamesHubScreen()),
    ),
    GoRoute(
      path: '/mini-games/play/:gameId',
      pageBuilder: (context, state) {
        final gameId = state.pathParameters['gameId'] ?? 'match_alphabet';
        return _junglePage(state, MiniGamePlayScreen(gameId: gameId));
      },
    ),
    GoRoute(
      path: '/rewards',
      pageBuilder: (context, state) =>
          _junglePage(state, const RewardsScreen()),
    ),
    GoRoute(
      path: '/settings',
      pageBuilder: (context, state) =>
          _junglePage(state, const SettingsScreen()),
    ),
  ],
);
