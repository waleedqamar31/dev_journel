enum RoadmapCategory {
  flutter,
  dart,
  git,
  firebase,
  restApis,
  stateManagement,
  architecture,
  testing,
  deployment,
}

extension RoadmapCategoryX on RoadmapCategory {
  String get label {
    switch (this) {
      case RoadmapCategory.flutter:
        return 'Flutter';
      case RoadmapCategory.dart:
        return 'Dart';
      case RoadmapCategory.git:
        return 'Git';
      case RoadmapCategory.firebase:
        return 'Firebase';
      case RoadmapCategory.restApis:
        return 'REST APIs';
      case RoadmapCategory.stateManagement:
        return 'State Management';
      case RoadmapCategory.architecture:
        return 'Architecture';
      case RoadmapCategory.testing:
        return 'Testing';
      case RoadmapCategory.deployment:
        return 'Deployment';
    }
  }
}

enum DifficultyLevel { beginner, intermediate, advanced }

extension DifficultyLevelX on DifficultyLevel {
  String get label {
    switch (this) {
      case DifficultyLevel.beginner:
        return 'Beginner';
      case DifficultyLevel.intermediate:
        return 'Intermediate';
      case DifficultyLevel.advanced:
        return 'Advanced';
    }
  }
}

class RoadmapLesson {
  const RoadmapLesson({
    required this.id,
    required this.category,
    required this.title,
    required this.description,
    required this.difficulty,
    required this.completed,
    required this.estimatedMinutes,
  });

  final String id;
  final RoadmapCategory category;
  final String title;
  final String description;
  final DifficultyLevel difficulty;
  final bool completed;
  final int estimatedMinutes;

  RoadmapLesson copyWith({
    String? id,
    RoadmapCategory? category,
    String? title,
    String? description,
    DifficultyLevel? difficulty,
    bool? completed,
    int? estimatedMinutes,
  }) {
    return RoadmapLesson(
      id: id ?? this.id,
      category: category ?? this.category,
      title: title ?? this.title,
      description: description ?? this.description,
      difficulty: difficulty ?? this.difficulty,
      completed: completed ?? this.completed,
      estimatedMinutes: estimatedMinutes ?? this.estimatedMinutes,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'category': category.name,
    'title': title,
    'description': description,
    'difficulty': difficulty.name,
    'completed': completed,
    'estimatedMinutes': estimatedMinutes,
  };

  factory RoadmapLesson.fromJson(Map<String, dynamic> json) {
    return RoadmapLesson(
      id: json['id'] as String,
      category: RoadmapCategory.values.firstWhere(
        (value) => value.name == json['category'],
        orElse: () => RoadmapCategory.flutter,
      ),
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      difficulty: DifficultyLevel.values.firstWhere(
        (value) => value.name == json['difficulty'],
        orElse: () => DifficultyLevel.beginner,
      ),
      completed: json['completed'] as bool? ?? false,
      estimatedMinutes: json['estimatedMinutes'] as int? ?? 0,
    );
  }
}
