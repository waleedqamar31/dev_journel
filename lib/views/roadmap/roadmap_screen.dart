import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/roadmap_tile.dart';
import '../../core/widgets/section_header.dart';
import '../../models/roadmap_lesson.dart';

class RoadmapScreen extends ConsumerWidget {
  const RoadmapScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(roadmapViewModelProvider);
    final viewModel = ref.read(roadmapViewModelProvider.notifier);
    final visibleLessons = viewModel.visibleLessons;

    return Scaffold(
      appBar: AppBar(title: const Text('Roadmap')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          LinearProgressIndicator(value: state.progress),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Categories'),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ChoiceChip(
                label: const Text('All'),
                selected: state.selectedCategory == null,
                onSelected: (_) => viewModel.filter(null),
              ),
              for (final category in RoadmapCategory.values)
                ChoiceChip(
                  label: Text(category.label),
                  selected: state.selectedCategory == category,
                  onSelected: (_) => viewModel.filter(category),
                ),
            ],
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Lessons'),
          const SizedBox(height: 12),
          if (visibleLessons.isEmpty)
            const EmptyState(
              title: 'No lessons available',
              subtitle: 'Try clearing the category filter.',
              icon: Icons.map_outlined,
            )
          else
            for (final lesson in visibleLessons)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: RoadmapTile(
                  lesson: lesson,
                  onTap: () => viewModel.toggleCompleted(lesson.id),
                ),
              ),
        ],
      ),
    );
  }
}
