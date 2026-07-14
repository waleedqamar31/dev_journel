import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/roadmap_lesson.dart';
import '../repositories/roadmap_repository.dart';

class RoadmapState {
  const RoadmapState({
    required this.lessons,
    required this.progress,
    required this.selectedCategory,
  });

  final List<RoadmapLesson> lessons;
  final double progress;
  final RoadmapCategory? selectedCategory;

  factory RoadmapState.initial() =>
      const RoadmapState(lessons: [], progress: 0, selectedCategory: null);

  RoadmapState copyWith({
    List<RoadmapLesson>? lessons,
    double? progress,
    RoadmapCategory? selectedCategory,
    bool clearCategory = false,
  }) {
    return RoadmapState(
      lessons: lessons ?? this.lessons,
      progress: progress ?? this.progress,
      selectedCategory: clearCategory
          ? null
          : (selectedCategory ?? this.selectedCategory),
    );
  }
}

class RoadmapViewModel extends StateNotifier<RoadmapState> {
  RoadmapViewModel({
    required RoadmapRepository roadmapRepository,
    required void Function() onChanged,
  }) : _roadmapRepository = roadmapRepository,
       _onChanged = onChanged,
       super(RoadmapState.initial()) {
    load();
  }

  final RoadmapRepository _roadmapRepository;
  final void Function() _onChanged;

  void load() {
    final lessons = _roadmapRepository.getLessons();
    final progress = lessons.isEmpty
        ? 0.0
        : lessons.where((lesson) => lesson.completed).length / lessons.length;
    state = state.copyWith(lessons: lessons, progress: progress);
  }

  void filter(RoadmapCategory? category) {
    state = state.copyWith(
      selectedCategory: category,
      clearCategory: category == null,
    );
  }

  List<RoadmapLesson> get visibleLessons {
    if (state.selectedCategory == null) return state.lessons;
    return state.lessons
        .where((lesson) => lesson.category == state.selectedCategory)
        .toList();
  }

  Future<void> toggleCompleted(String id) async {
    await _roadmapRepository.toggleCompleted(id);
    load();
    _onChanged();
  }
}
