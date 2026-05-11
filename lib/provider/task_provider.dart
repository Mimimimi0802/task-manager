import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';

final taskProvider = StateNotifierProvider<TaskNotifier, List<Map>>(
  (ref) => TaskNotifier(),
);

class TaskNotifier extends StateNotifier<List<Map>> {
  final box = Hive.box('tasks');

  TaskNotifier() : super([]) {
    loadTasks();
  }

  void loadTasks() {
    state = box.values.toList().cast<Map>();
  }

  void addTask(String title) {
    box.add({'title': title, 'isDone': false});
    loadTasks();
  }

  void toggleTask(int index) {
    final task = box.getAt(index);
    box.putAt(index, {
      'title': task['title'],
      'isDone': !(task['isDone'] ?? false),
    });
    loadTasks();
  }

  void updateTask(int index, String title) {
    final task = box.getAt(index);
    box.putAt(index, {'title': title, 'isDone': task['isDone']});
    loadTasks();
  }

  void deleteTask(int index) {
    box.deleteAt(index);
    loadTasks();
  }
}
