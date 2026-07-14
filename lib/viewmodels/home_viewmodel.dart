import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/constants/app_constants.dart';
import '../models/badge_model.dart';
import '../models/journal_entry.dart';
import '../models/roadmap_lesson.dart';
import '../models/task_model.dart';
import '../models/user_profile.dart';
import '../repositories/badge_repository.dart';
import '../repositories/journal_repository.dart';
import '../repositories/profile_repository.dart';
import '../repositories/roadmap_repository.dart';
import '../repositories/task_repository.dart';

class DashboardMetric {
  const DashboardMetric(this.label, this.value, this.icon);

  final String label;
  final String value;
  final String icon;
}

class TimelineEntry {
  const TimelineEntry({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final String title;
  final String subtitle;
  final String icon;
  final int color;
}

class HomeState {
  const HomeState({
    required this.greeting,
    required this.metrics,
    required this.quickStats,
    required this.timeline,
    required this.quote,
    required this.currentStreak,
    required this.xp,
    required this.level,
    required this.todayProgress,
    required this.tasks,
    required this.journals,
    required this.lessons,
    required this.badges,
    required this.profile,
  });

  final String greeting;
  final List<DashboardMetric> metrics;
  final List<DashboardMetric> quickStats;
  final List<TimelineEntry> timeline;
  final String quote;
  final int currentStreak;
  final int xp;
  final int level;
  final double todayProgress;
  final List<TaskModel> tasks;
  final List<JournalEntry> journals;
  final List<RoadmapLesson> lessons;
  final List<BadgeModel> badges;
  final UserProfile profile;

  factory HomeState.initial() => HomeState(
    greeting: 'Good Morning, ${AppConstants.userName} 👋',
    metrics: const [],
    quickStats: const [],
    timeline: const [],
    quote: AppConstants.quotePool.first,
    currentStreak: 0,
    xp: 0,
    level: 1,
    todayProgress: 0,
    tasks: const [],
    journals: const [],
    lessons: const [],
    badges: const [],
    profile: UserProfile.seed(),
  );
}

class HomeViewModel extends StateNotifier<HomeState> {
  HomeViewModel({
    required JournalRepository journalRepository,
    required TaskRepository taskRepository,
    required RoadmapRepository roadmapRepository,
    required BadgeRepository badgeRepository,
    required ProfileRepository profileRepository,
  }) : _journalRepository = journalRepository,
       _taskRepository = taskRepository,
       _roadmapRepository = roadmapRepository,
       _badgeRepository = badgeRepository,
       _profileRepository = profileRepository,
       super(HomeState.initial()) {
    refresh();
  }

  final JournalRepository _journalRepository;
  final TaskRepository _taskRepository;
  final RoadmapRepository _roadmapRepository;
  final BadgeRepository _badgeRepository;
  final ProfileRepository _profileRepository;

  void refresh() {
    final journals = _journalRepository.getEntries();
    final tasks = _taskRepository.getTasks();
    final lessons = _roadmapRepository.getLessons();
    final badges = _badgeRepository.getBadges();
    final profile = _profileRepository.getProfile();
    final completedLessons = lessons.where((lesson) => lesson.completed).length;
    final completedTasks = tasks.where((task) => task.completed).length;
    final currentStreak = math.max(
      profile.streak,
      journals.isEmpty ? 0 : 1 + journals.length,
    );
    final totalXp =
        profile.xp +
        (journals.length * 20) +
        (completedLessons * 30) +
        (completedTasks * 10);
    final level = math.max(1, (totalXp ~/ 100) + 1);
    final todayProgress = journals.isEmpty
        ? 0.0
        : math.min(1.0, (completedTasks + completedLessons) / 10.0);

    state = HomeState(
      greeting: 'Good Morning, ${profile.name} 👋',
      metrics: [
        DashboardMetric(
          'Current Streak',
          '$currentStreak days',
          'local_fire_department',
        ),
        DashboardMetric('XP', '$totalXp XP', 'bolt'),
        DashboardMetric('Level', 'Lv $level', 'workspace_premium'),
        DashboardMetric(
          'Today\'s Progress',
          '${(todayProgress * 100).round()}%',
          'trending_up',
        ),
      ],
      quickStats: [
        DashboardMetric('Journal Entries', '${journals.length}', 'menu_book'),
        DashboardMetric(
          'Days Active',
          '${_journalRepository.totalDaysActive()}',
          'calendar_month',
        ),
        DashboardMetric(
          'Tasks Completed',
          '${_journalRepository.totalTasksCompleted() + completedTasks}',
          'task_alt',
        ),
        DashboardMetric(
          'Concepts Learned',
          '${_journalRepository.totalConceptsLearned()}',
          'psychology_alt',
        ),
      ],
      timeline: _buildTimeline(journals, tasks, lessons),
      quote:
          AppConstants.quotePool[(journals.length + lessons.length) %
              AppConstants.quotePool.length],
      currentStreak: currentStreak,
      xp: totalXp,
      level: level,
      todayProgress: todayProgress,
      tasks: tasks,
      journals: journals,
      lessons: lessons,
      badges: badges,
      profile: profile,
    );
  }

  List<TimelineEntry> _buildTimeline(
    List<JournalEntry> journals,
    List<TaskModel> tasks,
    List<RoadmapLesson> lessons,
  ) {
    final entries = <TimelineEntry>[];
    if (journals.isNotEmpty) {
      entries.add(
        TimelineEntry(
          title: 'Latest journal saved',
          subtitle: journals.first.learned,
          icon: 'edit_note',
          color: 0xFF0F766E,
        ),
      );
    }
    if (tasks.any((task) => task.completed)) {
      entries.add(
        TimelineEntry(
          title: 'Task completed',
          subtitle: tasks.firstWhere((task) => task.completed).title,
          icon: 'check_circle',
          color: 0xFF2563EB,
        ),
      );
    }
    if (lessons.any((lesson) => lesson.completed)) {
      entries.add(
        TimelineEntry(
          title: 'Roadmap progress',
          subtitle: lessons.firstWhere((lesson) => lesson.completed).title,
          icon: 'rocket_launch',
          color: 0xFFF59E0B,
        ),
      );
    }
    return entries;
  }
}
