import 'package:flutter/material.dart';

enum JournalMood { great, good, okay, low, exhausted }

extension JournalMoodX on JournalMood {
  String get label {
    switch (this) {
      case JournalMood.great:
        return 'Great';
      case JournalMood.good:
        return 'Good';
      case JournalMood.okay:
        return 'Okay';
      case JournalMood.low:
        return 'Low';
      case JournalMood.exhausted:
        return 'Exhausted';
    }
  }

  IconData get icon {
    switch (this) {
      case JournalMood.great:
        return Icons.sentiment_very_satisfied_rounded;
      case JournalMood.good:
        return Icons.sentiment_satisfied_alt_rounded;
      case JournalMood.okay:
        return Icons.sentiment_neutral_rounded;
      case JournalMood.low:
        return Icons.sentiment_dissatisfied_rounded;
      case JournalMood.exhausted:
        return Icons.bedtime_rounded;
    }
  }
}

class JournalEntry {
  const JournalEntry({
    required this.id,
    required this.date,
    required this.mood,
    required this.tasks,
    required this.learned,
    required this.bugsSolved,
    required this.codeSnippets,
    required this.resources,
    required this.tomorrowGoals,
    required this.favorite,
    required this.createdAt,
    required this.updatedAt,
  });

  final String id;
  final DateTime date;
  final JournalMood mood;
  final List<String> tasks;
  final String learned;
  final String bugsSolved;
  final String codeSnippets;
  final List<String> resources;
  final String tomorrowGoals;
  final bool favorite;
  final DateTime createdAt;
  final DateTime updatedAt;

  JournalEntry copyWith({
    String? id,
    DateTime? date,
    JournalMood? mood,
    List<String>? tasks,
    String? learned,
    String? bugsSolved,
    String? codeSnippets,
    List<String>? resources,
    String? tomorrowGoals,
    bool? favorite,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return JournalEntry(
      id: id ?? this.id,
      date: date ?? this.date,
      mood: mood ?? this.mood,
      tasks: tasks ?? this.tasks,
      learned: learned ?? this.learned,
      bugsSolved: bugsSolved ?? this.bugsSolved,
      codeSnippets: codeSnippets ?? this.codeSnippets,
      resources: resources ?? this.resources,
      tomorrowGoals: tomorrowGoals ?? this.tomorrowGoals,
      favorite: favorite ?? this.favorite,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'date': date.toIso8601String(),
    'mood': mood.name,
    'tasks': tasks,
    'learned': learned,
    'bugsSolved': bugsSolved,
    'codeSnippets': codeSnippets,
    'resources': resources,
    'tomorrowGoals': tomorrowGoals,
    'favorite': favorite,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  factory JournalEntry.fromJson(Map<String, dynamic> json) {
    return JournalEntry(
      id: json['id'] as String,
      date: DateTime.parse(json['date'] as String),
      mood: JournalMood.values.firstWhere(
        (value) => value.name == json['mood'],
        orElse: () => JournalMood.good,
      ),
      tasks: List<String>.from(json['tasks'] as List? ?? const []),
      learned: json['learned'] as String? ?? '',
      bugsSolved: json['bugsSolved'] as String? ?? '',
      codeSnippets: json['codeSnippets'] as String? ?? '',
      resources: List<String>.from(json['resources'] as List? ?? const []),
      tomorrowGoals: json['tomorrowGoals'] as String? ?? '',
      favorite: json['favorite'] as bool? ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }
}
