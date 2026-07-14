import 'package:flutter/material.dart';

import '../../models/roadmap_lesson.dart';

class RoadmapTile extends StatelessWidget {
  const RoadmapTile({super.key, required this.lesson, required this.onTap});

  final RoadmapLesson lesson;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        title: Text(lesson.title),
        subtitle: Text(
          '${lesson.category.label} • ${lesson.difficulty.label} • ${lesson.estimatedMinutes} min',
        ),
        trailing: Icon(
          lesson.completed
              ? Icons.check_circle_rounded
              : Icons.radio_button_unchecked_rounded,
          color: lesson.completed
              ? Theme.of(context).colorScheme.primary
              : null,
        ),
      ),
    );
  }
}
