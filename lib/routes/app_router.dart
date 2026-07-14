import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../views/achievements/achievements_screen.dart';
import '../auth/views/login_screen.dart';
import '../auth/views/signin_screen.dart';
import '../views/home/home_screen.dart';
import '../views/journal/journal_screen.dart';
import '../views/onboarding/onboarding_screen.dart';
import '../views/profile/profile_screen.dart';
import '../views/roadmap/roadmap_screen.dart';
import '../views/settings/settings_screen.dart';
import '../views/shell/app_shell.dart';
import '../views/splash/splash_screen.dart';

class RouteNames {
  static const splash = 'splash';
  static const onboarding = 'onboarding';
  static const home = 'home';
  static const journal = 'journal';
  static const roadmap = 'roadmap';
  static const profile = 'profile';
  static const settings = 'settings';
  static const achievements = 'achievements';
  static const login = 'login';
  static const signup = 'signup';
}

GoRouter buildAppRouter(Ref ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        name: RouteNames.splash,
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        name: RouteNames.onboarding,
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        name: RouteNames.login,
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        name: RouteNames.signup,
        builder: (_, __) => const SignupScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: '/home',
            name: RouteNames.home,
            builder: (_, __) => const HomeScreen(),
          ),
          GoRoute(
            path: '/journal',
            name: RouteNames.journal,
            builder: (_, __) => const JournalScreen(),
          ),
          GoRoute(
            path: '/roadmap',
            name: RouteNames.roadmap,
            builder: (_, __) => const RoadmapScreen(),
          ),
          GoRoute(
            path: '/profile',
            name: RouteNames.profile,
            builder: (_, __) => const ProfileScreen(),
          ),
          GoRoute(
            path: '/settings',
            name: RouteNames.settings,
            builder: (_, __) => const SettingsScreen(),
          ),
          GoRoute(
            path: '/achievements',
            name: RouteNames.achievements,
            builder: (_, __) => const AchievementsScreen(),
          ),
        ],
      ),
    ],
  );
}
