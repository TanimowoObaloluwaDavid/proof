import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/bake_screen.dart';
import '../screens/formula_screen.dart';
import '../screens/journal_screen.dart';
import '../screens/learn_screen.dart';
import '../screens/log_screen.dart';
import '../screens/pantry_screen.dart';
import '../screens/recap_screen.dart';
import '../screens/starter_screen.dart';
import '../screens/timeline_screen.dart';
import '../screens/today_screen.dart';
import '../screens/welcome_screen.dart';
import '../screens/you_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      pageBuilder: (context, state) => _page(state, const WelcomeScreen()),
    ),
    GoRoute(
      path: '/today',
      pageBuilder: (context, state) => _page(state, const TodayScreen()),
    ),
    GoRoute(
      path: '/starter',
      pageBuilder: (context, state) => _page(state, const StarterScreen()),
    ),
    GoRoute(
      path: '/formula',
      pageBuilder: (context, state) => _page(state, const FormulaScreen()),
    ),
    GoRoute(
      path: '/timeline',
      pageBuilder: (context, state) => _page(state, const TimelineScreen()),
    ),
    GoRoute(
      path: '/bake',
      pageBuilder: (context, state) => _page(state, const BakeScreen()),
    ),
    GoRoute(
      path: '/log',
      pageBuilder: (context, state) => _page(state, const LogScreen()),
    ),
    GoRoute(
      path: '/journal',
      pageBuilder: (context, state) => _page(state, const JournalScreen()),
    ),
    GoRoute(
      path: '/recap',
      pageBuilder: (context, state) => _page(state, const RecapScreen()),
    ),
    GoRoute(
      path: '/learn',
      pageBuilder: (context, state) => _page(state, const LearnScreen()),
    ),
    GoRoute(
      path: '/pantry',
      pageBuilder: (context, state) => _page(state, const PantryScreen()),
    ),
    GoRoute(
      path: '/you',
      pageBuilder: (context, state) => _page(state, const YouScreen()),
    ),
  ],
);

Page<void> _page(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionDuration: const Duration(milliseconds: 260),
    reverseTransitionDuration: const Duration(milliseconds: 220),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.02, 0.015),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}
