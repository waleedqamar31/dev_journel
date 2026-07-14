import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/journal_card.dart';
import '../../core/widgets/mood_selector.dart';
import '../../core/widgets/search_bar.dart';
import '../../core/widgets/section_header.dart';
import '../../models/journal_entry.dart';
import '../widgets/glass_text_field.dart';

class JournalScreen extends ConsumerWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(journalViewModelProvider);
    final viewModel = ref.read(journalViewModelProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Journal')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openComposer(context, ref),
        child: const Icon(Icons.add_rounded),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SearchBarWidget(
            hintText: 'Search journal entries',
            onChanged: viewModel.search,
          ),
          const SizedBox(height: 16),
          MoodSelector(
            value: state.selectedMood,
            onChanged: viewModel.filterMood,
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Entries by Month'),
          const SizedBox(height: 12),
          if (state.filteredEntries.isEmpty)
            const EmptyState(
              title: 'No journals found',
              subtitle: 'Write your first reflection or clear the filters.',
              icon: Icons.menu_book_outlined,
            )
          else
            ...viewModel.groupedByMonth().entries.map(
              (group) => Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        group.key,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    for (final entry in group.value)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: JournalCard(
                          entry: entry,
                          onFavoriteToggle: () =>
                              viewModel.toggleFavorite(entry.id),
                          onDelete: () => viewModel.deleteJournal(entry.id),
                          onTap: () =>
                              _openComposer(context, ref, existing: entry),
                        ),
                      ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _openComposer(
    BuildContext context,
    WidgetRef ref, {
    JournalEntry? existing,
  }) async {
    final viewModel = ref.read(journalViewModelProvider.notifier);
    final draft = viewModel.createDraft(existing: existing);
    final titleController = TextEditingController(text: draft.learned);
    final learnedController = TextEditingController(text: draft.learned);
    final bugsController = TextEditingController(text: draft.bugsSolved);
    final goalsController = TextEditingController(text: draft.tomorrowGoals);

    final result = await showModalBottomSheet<JournalEntry>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  existing == null ? 'New Journal' : 'Edit Journal',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                GlassTextField(
                  label: 'Today\'s focus',
                  icon: Icons.edit_note_rounded,
                  controller: titleController,
                ),
                const SizedBox(height: 12),
                GlassTextField(
                  label: 'What I learned today',
                  icon: Icons.psychology_alt_rounded,
                  controller: learnedController,
                ),
                const SizedBox(height: 12),
                GlassTextField(
                  label: 'Bugs solved',
                  icon: Icons.bug_report_rounded,
                  controller: bugsController,
                ),
                const SizedBox(height: 12),
                GlassTextField(
                  label: 'Tomorrow\'s goals',
                  icon: Icons.flag_rounded,
                  controller: goalsController,
                ),
                const SizedBox(height: 20),
                FilledButton(
                  onPressed: () {
                    Navigator.pop(
                      context,
                      draft.copyWith(
                        learned: learnedController.text.trim().isEmpty
                            ? titleController.text.trim()
                            : learnedController.text.trim(),
                        bugsSolved: bugsController.text.trim(),
                        tomorrowGoals: goalsController.text.trim(),
                        updatedAt: DateTime.now(),
                        createdAt: existing?.createdAt ?? draft.createdAt,
                        favorite: existing?.favorite ?? draft.favorite,
                      ),
                    );
                  },
                  child: const Text('Save Journal'),
                ),
              ],
            ),
          ),
        );
      },
    );

    if (result != null) {
      await viewModel.saveJournal(result);
    }
  }
}
