import 'package:hive/hive.dart';

import '../core/constants/app_constants.dart';
import '../models/task_model.dart';

class TaskRepository {
  Box<dynamic> get _box => Hive.box<dynamic>(AppConstants.taskBox);

  List<TaskModel> getTasks() {
    final tasks = _box.values
        .whereType<Map>()
        .map((task) => TaskModel.fromJson(Map<String, dynamic>.from(task)))
        .toList();
    tasks.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return tasks;
  }

  Future<void> save(TaskModel task) async {
    await _box.put(task.id, task.toJson());
  }

  Future<void> toggleCompleted(String id) async {
    final task = getTasks().firstWhere((entry) => entry.id == id);
    await save(task.copyWith(completed: !task.completed));
  }

  Future<void> delete(String id) async => _box.delete(id);
}
