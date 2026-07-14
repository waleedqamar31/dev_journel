import 'package:hive/hive.dart';

import '../core/constants/app_constants.dart';
import '../models/roadmap_lesson.dart';

class RoadmapRepository {
  Box<dynamic> get _box => Hive.box<dynamic>(AppConstants.roadmapBox);

  List<RoadmapLesson> getLessons() {
    final lessons = _box.values
        .whereType<Map>()
        .map(
          (lesson) => RoadmapLesson.fromJson(Map<String, dynamic>.from(lesson)),
        )
        .toList();
    lessons.sort((a, b) => a.category.index.compareTo(b.category.index));
    return lessons;
  }

  Future<void> save(RoadmapLesson lesson) async {
    await _box.put(lesson.id, lesson.toJson());
  }

  Future<void> toggleCompleted(String id) async {
    final lesson = getLessons().firstWhere((entry) => entry.id == id);
    await save(lesson.copyWith(completed: !lesson.completed));
  }

  Map<RoadmapCategory, List<RoadmapLesson>> groupedByCategory() {
    final map = <RoadmapCategory, List<RoadmapLesson>>{};
    for (final lesson in getLessons()) {
      map.putIfAbsent(lesson.category, () => []).add(lesson);
    }
    return map;
  }
}
