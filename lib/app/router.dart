import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/providers/user_state_provider.dart';
import '../features/explore/presentation/explore_screen.dart';
import '../features/favorites/presentation/favorites_screen.dart';
import '../features/glossary/presentation/glossary_screen.dart';
import '../features/help/presentation/help_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/lesson/presentation/lesson_detail_screen.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/quiz/presentation/quiz_screen.dart';
import '../features/settings/presentation/settings_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final user = ref.watch(userStateProvider);
  return GoRouter(
    initialLocation: user.onboardingSeen ? '/home' : '/onboarding',
    routes: <RouteBase>[
      GoRoute(
        path: '/onboarding',
        pageBuilder: (context, state) => _buildTransitionPage(
          state: state,
          child: const OnboardingScreen(),
          reduceMotion: user.reduceMotion,
        ),
      ),
      GoRoute(
        path: '/home',
        pageBuilder: (context, state) => _buildTransitionPage(
          state: state,
          child: const HomeScreen(),
          reduceMotion: user.reduceMotion,
        ),
      ),
      GoRoute(
        path: '/explore',
        pageBuilder: (context, state) => _buildTransitionPage(
          state: state,
          child: const ExploreScreen(),
          reduceMotion: user.reduceMotion,
        ),
      ),
      GoRoute(
        path: '/quiz',
        pageBuilder: (context, state) => _buildTransitionPage(
          state: state,
          child: const QuizScreen(),
          reduceMotion: user.reduceMotion,
        ),
      ),
      GoRoute(
        path: '/glossary',
        pageBuilder: (context, state) => _buildTransitionPage(
          state: state,
          child: const GlossaryScreen(),
          reduceMotion: user.reduceMotion,
        ),
      ),
      GoRoute(
        path: '/favorites',
        pageBuilder: (context, state) => _buildTransitionPage(
          state: state,
          child: const FavoritesScreen(),
          reduceMotion: user.reduceMotion,
        ),
      ),
      GoRoute(
        path: '/help',
        pageBuilder: (context, state) => _buildTransitionPage(
          state: state,
          child: const HelpScreen(),
          reduceMotion: user.reduceMotion,
        ),
      ),
      GoRoute(
        path: '/settings',
        pageBuilder: (context, state) => _buildTransitionPage(
          state: state,
          child: const SettingsScreen(),
          reduceMotion: user.reduceMotion,
        ),
      ),
      GoRoute(
        path: '/lesson/:id',
        pageBuilder: (context, state) => _buildTransitionPage(
          state: state,
          child: LessonDetailScreen(lessonId: state.pathParameters['id'] ?? ''),
          reduceMotion: user.reduceMotion,
        ),
      ),
    ],
  );
});

CustomTransitionPage<void> _buildTransitionPage({
  required GoRouterState state,
  required Widget child,
  required bool reduceMotion,
}) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: reduceMotion
        ? Duration.zero
        : const Duration(milliseconds: 280),
    reverseTransitionDuration: reduceMotion
        ? Duration.zero
        : const Duration(milliseconds: 220),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final offsetTween = Tween<Offset>(
        begin: const Offset(0.0, 0.04),
        end: Offset.zero,
      );
      return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: SlideTransition(
          position: animation.drive(
            offsetTween.chain(CurveTween(curve: Curves.easeOutCubic)),
          ),
          child: child,
        ),
      );
    },
  );
}
