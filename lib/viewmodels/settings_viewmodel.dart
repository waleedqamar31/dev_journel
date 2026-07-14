import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../repositories/settings_repository.dart';

class SettingsState {
  const SettingsState({
    required this.themeMode,
    required this.notificationsEnabled,
    required this.onboardingCompleted,
    required this.statusMessage,
  });

  final ThemeMode themeMode;
  final bool notificationsEnabled;
  final bool onboardingCompleted;
  final String statusMessage;

  SettingsState copyWith({
    ThemeMode? themeMode,
    bool? notificationsEnabled,
    bool? onboardingCompleted,
    String? statusMessage,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      statusMessage: statusMessage ?? this.statusMessage,
    );
  }
}

class SettingsViewModel extends StateNotifier<SettingsState> {
  SettingsViewModel(this._repository)
    : super(
        SettingsState(
          themeMode: _repository.isDarkMode()
              ? ThemeMode.dark
              : ThemeMode.light,
          notificationsEnabled: _repository.notificationsEnabled(),
          onboardingCompleted: _repository.seenOnboarding(),
          statusMessage: 'Ready',
        ),
      );

  final SettingsRepository _repository;

  Future<void> toggleTheme(bool enabled) async {
    await _repository.setDarkMode(enabled);
    state = state.copyWith(
      themeMode: enabled ? ThemeMode.dark : ThemeMode.light,
      statusMessage: 'Theme updated',
    );
  }

  Future<void> toggleNotifications(bool enabled) async {
    await _repository.setNotifications(enabled);
    state = state.copyWith(
      notificationsEnabled: enabled,
      statusMessage: 'Notification preference saved',
    );
  }

  Future<void> completeOnboarding() async {
    await _repository.setOnboardingSeen(true);
    state = state.copyWith(onboardingCompleted: true);
  }
}
