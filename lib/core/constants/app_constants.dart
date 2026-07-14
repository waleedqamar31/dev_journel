import 'package:flutter/material.dart';

class AppConstants {
  static const String appName = 'DEV Journal';
  static const String userName = 'Waleed';
  static const String userFirstName = 'Waleed';

  static const journalBox = 'journal_entries_box';
  static const taskBox = 'task_box';
  static const roadmapBox = 'roadmap_box';
  static const badgeBox = 'badge_box';
  static const profileBox = 'profile_box';
  static const settingsBox = 'settings_box';

  static const seenOnboardingKey = 'seen_onboarding';
  static const darkModeKey = 'dark_mode_enabled';
  static const notificationsKey = 'notifications_enabled';

  static const List<String> quotePool = [
    'Small daily improvements become undeniable compound growth.',
    'Shipping consistently beats waiting for perfect conditions.',
    'Debugging is the process of understanding your own assumptions.',
    'The sharpest interns document what they learn while they learn it.',
  ];

  static const List<Color> dashboardGradient = [
    Color(0xFF0F172A),
    Color(0xFF111C33),
    Color(0xFF1D2742),
  ];

  static const Color accent = Color(0xFF7DD3FC);
  static const Color accentWarm = Color(0xFFF59E0B);
  static const Color surfaceTint = Color(0xFF182033);
}
