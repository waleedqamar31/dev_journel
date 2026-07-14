import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/badge_model.dart';
import '../../models/journal_entry.dart';
import '../../models/roadmap_lesson.dart';
import '../../models/task_model.dart';
import '../../models/user_profile.dart';
import '../constants/app_constants.dart';

class AppBootstrap {
  static SharedPreferences? _prefs;

  static SharedPreferences get prefs {
    final instance = _prefs;
    if (instance == null) {
      throw StateError(
        'AppBootstrap.initialize must be awaited before runApp.',
      );
    }
    return instance;
  }

  static Future<void> initialize() async {
    await Hive.initFlutter();
    _prefs = await SharedPreferences.getInstance();

    await Future.wait([
      Hive.openBox<dynamic>(AppConstants.journalBox),
      Hive.openBox<dynamic>(AppConstants.taskBox),
      Hive.openBox<dynamic>(AppConstants.roadmapBox),
      Hive.openBox<dynamic>(AppConstants.badgeBox),
      Hive.openBox<dynamic>(AppConstants.profileBox),
      Hive.openBox<dynamic>(AppConstants.settingsBox),
    ]);

    final prefs = _prefs!;
    if (!prefs.containsKey(AppConstants.seenOnboardingKey)) {
      await prefs.setBool(AppConstants.seenOnboardingKey, false);
    }
    if (!prefs.containsKey(AppConstants.darkModeKey)) {
      await prefs.setBool(AppConstants.darkModeKey, false);
    }
    if (!prefs.containsKey(AppConstants.notificationsKey)) {
      await prefs.setBool(AppConstants.notificationsKey, true);
    }

    final journals = Hive.box<dynamic>(AppConstants.journalBox);
    final tasks = Hive.box<dynamic>(AppConstants.taskBox);
    final roadmap = Hive.box<dynamic>(AppConstants.roadmapBox);
    final badges = Hive.box<dynamic>(AppConstants.badgeBox);
    final profile = Hive.box<dynamic>(AppConstants.profileBox);

    if (journals.isEmpty) {
      for (final entry in _seedJournals()) {
        await journals.put(entry.id, entry.toJson());
      }
    }
    if (tasks.isEmpty) {
      for (final entry in _seedTasks()) {
        await tasks.put(entry.id, entry.toJson());
      }
    }
    if (roadmap.isEmpty) {
      for (final entry in _seedRoadmap()) {
        await roadmap.put(entry.id, entry.toJson());
      }
    }
    if (badges.isEmpty) {
      for (final entry in _seedBadges()) {
        await badges.put(entry.id, entry.toJson());
      }
    }
    if (profile.isEmpty) {
      final entry = UserProfile.seed();
      await profile.put(entry.id, entry.toJson());
    }
  }

  static List<JournalEntry> _seedJournals() => [
    JournalEntry(
      id: 'journal-1',
      date: DateTime.now().subtract(const Duration(days: 1)),
      mood: JournalMood.great,
      tasks: const [
        'Implemented auth form validation',
        'Reviewed pull request #42',
      ],
      learned:
          'I learned how to structure providers around a repository boundary.',
      bugsSolved: 'Fixed a null-state issue in the profile loader.',
      codeSnippets:
          'ref.read(journalViewModelProvider.notifier).toggleFavorite(id);',
      resources: const ['https://riverpod.dev', 'https://docs.flutter.dev'],
      tomorrowGoals: 'Ship the journal editor and polish the empty states.',
      favorite: true,
      createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 3)),
      updatedAt: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
    ),
    JournalEntry(
      id: 'journal-2',
      date: DateTime.now(),
      mood: JournalMood.good,
      tasks: const [
        'Refactored home dashboard',
        'Added roadmap progress cards',
      ],
      learned:
          'Material 3 cards feel much more cohesive when the spacing is consistent.',
      bugsSolved: 'Resolved a routing mismatch in the shell scaffold.',
      codeSnippets:
          'GoRoute(path: \'/home\', name: RouteNames.home, builder: ...)',
      resources: const ['https://go-router.dev'],
      tomorrowGoals: 'Add export data and contribution graph enhancements.',
      favorite: false,
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
      updatedAt: DateTime.now().subtract(const Duration(hours: 5)),
    ),
  ];

  static List<TaskModel> _seedTasks() => [
    TaskModel(
      id: 'task-1',
      title: 'Read Riverpod docs',
      completed: true,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    TaskModel(
      id: 'task-2',
      title: 'Write a daily journal entry',
      completed: false,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  static List<RoadmapLesson> _seedRoadmap() => [
    RoadmapLesson(
      id: 'roadmap-1',
      category: RoadmapCategory.flutter,
      title: 'Widget composition basics',
      description:
          'Understand how to break screens into small reusable widgets.',
      difficulty: DifficultyLevel.beginner,
      completed: true,
      estimatedMinutes: 40,
    ),
    RoadmapLesson(
      id: 'roadmap-2',
      category: RoadmapCategory.architecture,
      title: 'MVVM boundaries',
      description:
          'Keep UI, state, and data access isolated for maintainability.',
      difficulty: DifficultyLevel.intermediate,
      completed: false,
      estimatedMinutes: 55,
    ),
  ];

  static List<BadgeModel> _seedBadges() => [
    BadgeModel(
      id: 'badge-1',
      title: 'First Entry',
      description: 'Logged the first journal entry.',
      icon: 'edit_note',
      earned: true,
    ),
    BadgeModel(
      id: 'badge-2',
      title: 'Consistency Master',
      description: 'Built a streak of seven days.',
      icon: 'local_fire_department',
      earned: false,
    ),
    BadgeModel(
      id: 'badge-3',
      title: 'Bug Hunter',
      description: 'Tracked and solved tricky bugs.',
      icon: 'bug_report',
      earned: true,
    ),
  ];
}
