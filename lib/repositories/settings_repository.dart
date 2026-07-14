import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';

class SettingsRepository {
  SettingsRepository(this._prefs);

  final SharedPreferences _prefs;

  bool isDarkMode() => _prefs.getBool(AppConstants.darkModeKey) ?? false;
  bool notificationsEnabled() =>
      _prefs.getBool(AppConstants.notificationsKey) ?? true;
  bool seenOnboarding() =>
      _prefs.getBool(AppConstants.seenOnboardingKey) ?? false;

  Future<void> setDarkMode(bool enabled) async {
    await _prefs.setBool(AppConstants.darkModeKey, enabled);
  }

  Future<void> setNotifications(bool enabled) async {
    await _prefs.setBool(AppConstants.notificationsKey, enabled);
  }

  Future<void> setOnboardingSeen(bool seen) async {
    await _prefs.setBool(AppConstants.seenOnboardingKey, seen);
  }
}
