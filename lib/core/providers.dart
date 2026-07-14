import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../repositories/badge_repository.dart';
import '../repositories/journal_repository.dart';
import '../repositories/profile_repository.dart';
import '../repositories/roadmap_repository.dart';
import '../repositories/settings_repository.dart';
import '../repositories/task_repository.dart';
import '../routes/app_router.dart';
import '../viewmodels/achievements_viewmodel.dart';
import '../viewmodels/home_viewmodel.dart';
import '../viewmodels/journal_viewmodel.dart';
import '../viewmodels/onboarding_viewmodel.dart';
import '../viewmodels/profile_viewmodel.dart';
import '../viewmodels/roadmap_viewmodel.dart';
import '../viewmodels/settings_viewmodel.dart';
import '../viewmodels/splash_viewmodel.dart';
import 'services/app_bootstrap.dart';

final sharedPreferencesProvider = Provider((_) => AppBootstrap.prefs);

final journalRepositoryProvider = Provider((_) => JournalRepository());
final taskRepositoryProvider = Provider((_) => TaskRepository());
final roadmapRepositoryProvider = Provider((_) => RoadmapRepository());
final badgeRepositoryProvider = Provider((_) => BadgeRepository());
final profileRepositoryProvider = Provider((_) => ProfileRepository());
final settingsRepositoryProvider = Provider(
  (ref) => SettingsRepository(ref.watch(sharedPreferencesProvider)),
);

final settingsViewModelProvider =
    StateNotifierProvider<SettingsViewModel, SettingsState>(
      (ref) => SettingsViewModel(ref.watch(settingsRepositoryProvider)),
    );

final splashViewModelProvider =
    StateNotifierProvider<SplashViewModel, SplashState>(
      (ref) => SplashViewModel(ref.watch(settingsRepositoryProvider)),
    );

final onboardingViewModelProvider =
    StateNotifierProvider<OnboardingViewModel, OnboardingState>(
      (ref) => OnboardingViewModel(ref.watch(settingsRepositoryProvider)),
    );

final homeViewModelProvider = StateNotifierProvider<HomeViewModel, HomeState>((
  ref,
) {
  return HomeViewModel(
    journalRepository: ref.watch(journalRepositoryProvider),
    taskRepository: ref.watch(taskRepositoryProvider),
    roadmapRepository: ref.watch(roadmapRepositoryProvider),
    badgeRepository: ref.watch(badgeRepositoryProvider),
    profileRepository: ref.watch(profileRepositoryProvider),
  );
});

final achievementsViewModelProvider =
    StateNotifierProvider<AchievementsViewModel, AchievementsState>((ref) {
      return AchievementsViewModel(ref.watch(badgeRepositoryProvider));
    });

final journalViewModelProvider =
    StateNotifierProvider<JournalViewModel, JournalState>(
      (ref) => JournalViewModel(
        journalRepository: ref.watch(journalRepositoryProvider),
        onChanged: () {
          ref.read(homeViewModelProvider.notifier).refresh();
          ref.read(achievementsViewModelProvider.notifier).refresh();
        },
      ),
    );

final roadmapViewModelProvider =
    StateNotifierProvider<RoadmapViewModel, RoadmapState>(
      (ref) => RoadmapViewModel(
        roadmapRepository: ref.watch(roadmapRepositoryProvider),
        onChanged: () {
          ref.read(homeViewModelProvider.notifier).refresh();
          ref.read(achievementsViewModelProvider.notifier).refresh();
        },
      ),
    );

final profileViewModelProvider =
    StateNotifierProvider<ProfileViewModel, ProfileState>(
      (ref) => ProfileViewModel(
        profileRepository: ref.watch(profileRepositoryProvider),
        badgeRepository: ref.watch(badgeRepositoryProvider),
        onChanged: () => ref.read(homeViewModelProvider.notifier).refresh(),
      ),
    );

final appRouterProvider = Provider<GoRouter>((ref) {
  return buildAppRouter(ref);
});
