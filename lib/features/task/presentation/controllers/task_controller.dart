import 'package:get/get.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';

enum TaskFilter { all, completed, pending }

class TaskController extends GetxController {
  final TaskRepository _repository;

  TaskController(this._repository);

  final RxList<Task> _tasks = <Task>[].obs;
  final Rx<TaskFilter> filter = TaskFilter.all.obs;
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadTasks();
  }

  Future<void> loadTasks() async {
    final tasks = await _repository.getTasks();
    _tasks.assignAll(tasks);
  }

  List<Task> get filteredTasks {
    List<Task> result = _tasks;

    // Filter by completion status
    if (filter.value == TaskFilter.completed) {
      result = result.where((task) => task.isCompleted).toList();
    } else if (filter.value == TaskFilter.pending) {
      result = result.where((task) => !task.isCompleted).toList();
    }

    // Filter by search query
    if (searchQuery.isNotEmpty) {
      final query = searchQuery.value.toLowerCase();
      result = result.where((task) {
        return task.title.toLowerCase().contains(query) ||
            task.description.toLowerCase().contains(query);
      }).toList();
    }

    return result;
  }

  Future<void> addTask(Task task) async {
    await _repository.addTask(task);
    _tasks.add(task);
  }

  Future<void> updateTask(Task task) async {
    await _repository.updateTask(task);
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      _tasks[index] = task;
    }
  }

  Future<void> deleteTask(String id) async {
    await _repository.deleteTask(id);
    _tasks.removeWhere((t) => t.id == id);
  }

  Future<void> toggleTaskStatus(Task task) async {
    final updatedTask = task.copyWith(isCompleted: !task.isCompleted);
    await updateTask(updatedTask);
  }

  void setFilter(TaskFilter newFilter) {
    filter.value = newFilter;
  }

  void setSearchQuery(String query) {
    searchQuery.value = query;
  }
}
