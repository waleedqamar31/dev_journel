import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/journal_entry.dart';
import '../repositories/journal_repository.dart';

enum JournalSortMode { newest, oldest, favorites }

class JournalState {
  const JournalState({
    required this.entries,
    required this.filteredEntries,
    required this.searchQuery,
    required this.selectedMood,
    required this.sortMode,
    required this.isLoading,
  });

  final List<JournalEntry> entries;
  final List<JournalEntry> filteredEntries;
  final String searchQuery;
  final JournalMood? selectedMood;
  final JournalSortMode sortMode;
  final bool isLoading;

  factory JournalState.initial() => const JournalState(
    entries: [],
    filteredEntries: [],
    searchQuery: '',
    selectedMood: null,
    sortMode: JournalSortMode.newest,
    isLoading: false,
  );

  JournalState copyWith({
    List<JournalEntry>? entries,
    List<JournalEntry>? filteredEntries,
    String? searchQuery,
    JournalMood? selectedMood,
    bool clearMood = false,
    JournalSortMode? sortMode,
    bool? isLoading,
  }) {
    return JournalState(
      entries: entries ?? this.entries,
      filteredEntries: filteredEntries ?? this.filteredEntries,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedMood: clearMood ? null : (selectedMood ?? this.selectedMood),
      sortMode: sortMode ?? this.sortMode,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class JournalViewModel extends StateNotifier<JournalState> {
  JournalViewModel({
    required JournalRepository journalRepository,
    required void Function() onChanged,
  }) : _journalRepository = journalRepository,
       _onChanged = onChanged,
       super(JournalState.initial()) {
    load();
  }

  final JournalRepository _journalRepository;
  final void Function() _onChanged;

  void load() {
    final entries = _journalRepository.getEntries();
    state = state.copyWith(
      entries: entries,
      filteredEntries: _sortEntries(entries),
    );
  }

  void search(String query) {
    state = state.copyWith(searchQuery: query);
    _applyFilters();
  }

  void filterMood(JournalMood? mood) {
    state = state.copyWith(selectedMood: mood, clearMood: mood == null);
    _applyFilters();
  }

  void changeSortMode(JournalSortMode mode) {
    state = state.copyWith(sortMode: mode);
    _applyFilters();
  }

  Future<void> saveJournal(JournalEntry entry) async {
    state = state.copyWith(isLoading: true);
    await _journalRepository.save(entry);
    state = state.copyWith(isLoading: false);
    load();
    _onChanged();
  }

  Future<void> deleteJournal(String id) async {
    await _journalRepository.delete(id);
    load();
    _onChanged();
  }

  Future<void> toggleFavorite(String id) async {
    await _journalRepository.toggleFavorite(id);
    load();
    _onChanged();
  }

  JournalEntry createDraft({JournalEntry? existing}) {
    final now = DateTime.now();
    return existing ??
        JournalEntry(
          id: 'journal-${now.microsecondsSinceEpoch}',
          date: now,
          mood: JournalMood.good,
          tasks: const [],
          learned: '',
          bugsSolved: '',
          codeSnippets: '',
          resources: const [],
          tomorrowGoals: '',
          favorite: false,
          createdAt: now,
          updatedAt: now,
        );
  }

  void _applyFilters() {
    final filtered = _journalRepository.search(
      state.searchQuery,
      moodFilter: state.selectedMood,
    );
    state = state.copyWith(filteredEntries: _sortEntries(filtered));
  }

  List<JournalEntry> _sortEntries(List<JournalEntry> entries) {
    final sorted = [...entries];
    switch (state.sortMode) {
      case JournalSortMode.newest:
        sorted.sort((a, b) => b.date.compareTo(a.date));
        break;
      case JournalSortMode.oldest:
        sorted.sort((a, b) => a.date.compareTo(b.date));
        break;
      case JournalSortMode.favorites:
        sorted.sort((a, b) {
          if (a.favorite == b.favorite) {
            return b.date.compareTo(a.date);
          }
          return b.favorite ? 1 : -1;
        });
        break;
    }
    return sorted;
  }

  Map<String, List<JournalEntry>> groupedByMonth() {
    final groups = <String, List<JournalEntry>>{};
    for (final entry in state.filteredEntries) {
      final label = '${_monthName(entry.date.month)} ${entry.date.year}';
      groups.putIfAbsent(label, () => []).add(entry);
    }
    return groups;
  }

  String _monthName(int month) {
    const names = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return names[math.max(0, month - 1)];
  }
}
