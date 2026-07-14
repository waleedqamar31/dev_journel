import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/settings_repository.dart';

class OnboardingState {
  const OnboardingState({required this.completed});

  final bool completed;
}

class OnboardingViewModel extends StateNotifier<OnboardingState> {
  OnboardingViewModel(this._repository)
    : super(OnboardingState(completed: _repository.seenOnboarding()));

  final SettingsRepository _repository;

  Future<void> complete() async {
    await _repository.setOnboardingSeen(true);
    state = const OnboardingState(completed: true);
  }
}
