import 'package:flutter/material.dart';

import '../../models/journal_entry.dart';

class MoodSelector extends StatelessWidget {
  const MoodSelector({super.key, required this.value, required this.onChanged});

  final JournalMood? value;
  final ValueChanged<JournalMood?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        ChoiceChip(
          label: const Text('All'),
          selected: value == null,
          onSelected: (_) => onChanged(null),
        ),
        for (final mood in JournalMood.values)
          ChoiceChip(
            label: Text(mood.label),
            selected: value == mood,
            onSelected: (_) => onChanged(mood),
          ),
      ],
    );
  }
}
