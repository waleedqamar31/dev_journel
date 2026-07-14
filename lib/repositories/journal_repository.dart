import 'package:hive/hive.dart';

import '../core/constants/app_constants.dart';
import '../models/journal_entry.dart';

class JournalRepository {
  Box<dynamic> get _box => Hive.box<dynamic>(AppConstants.journalBox);

  List<JournalEntry> getEntries() {
    final entries = _box.values
        .whereType<Map>()
        .map((entry) => JournalEntry.fromJson(Map<String, dynamic>.from(entry)))
        .toList();
    entries.sort((a, b) => b.date.compareTo(a.date));
    return entries;
  }

  JournalEntry? getById(String id) {
    final raw = _box.get(id);
    if (raw is! Map) return null;
    return JournalEntry.fromJson(Map<String, dynamic>.from(raw));
  }

  Future<void> save(JournalEntry entry) async {
    await _box.put(entry.id, entry.toJson());
  }

  Future<void> delete(String id) async {
    await _box.delete(id);
  }

  Future<void> toggleFavorite(String id) async {
    final entry = getById(id);
    if (entry == null) return;
    await save(
      entry.copyWith(favorite: !entry.favorite, updatedAt: DateTime.now()),
    );
  }

  List<JournalEntry> search(String query, {JournalMood? moodFilter}) {
    final lowerQuery = query.toLowerCase().trim();
    return getEntries().where((entry) {
      final matchesQuery =
          lowerQuery.isEmpty ||
          [
            entry.learned,
            entry.bugsSolved,
            entry.codeSnippets,
            entry.tomorrowGoals,
            ...entry.tasks,
            ...entry.resources,
          ].any((value) => value.toLowerCase().contains(lowerQuery));
      final matchesMood = moodFilter == null || entry.mood == moodFilter;
      return matchesQuery && matchesMood;
    }).toList();
  }

  int totalConceptsLearned() =>
      getEntries().where((entry) => entry.learned.trim().isNotEmpty).length;

  int totalDaysActive() => getEntries()
      .map((entry) => entry.date.toIso8601String().split('T').first)
      .toSet()
      .length;

  int totalTasksCompleted() =>
      getEntries().fold<int>(0, (sum, entry) => sum + entry.tasks.length);
}
