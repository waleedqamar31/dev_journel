import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/settings_repository.dart';

class SplashState {
  const SplashState({required this.isOnboardingComplete});

  final bool isOnboardingComplete;
}

class SplashViewModel extends StateNotifier<SplashState> {
  SplashViewModel(this._repository)
    : super(SplashState(isOnboardingComplete: _repository.seenOnboarding()));

  final SettingsRepository _repository;

  Future<void> setOnboardingComplete() async {
    await _repository.setOnboardingSeen(true);
    state = const SplashState(isOnboardingComplete: true);
  }
}
