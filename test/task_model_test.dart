import 'package:flutter_test/flutter_test.dart';
import 'package:task_managment/features/task/data/models/task_model.dart';
import 'package:task_managment/features/task/domain/entities/task.dart';

void main() {
  group('TaskModel Tests', () {
    test('TaskModel should be created with required fields', () {
      final taskModel = TaskModel(
        id: '1',
        title: 'Test Task',
        description: 'Test Description',
      );

      expect(taskModel.id, '1');
      expect(taskModel.title, 'Test Task');
      expect(taskModel.description, 'Test Description');
      expect(taskModel.isCompleted, false);
      expect(taskModel.dueDate, isNull);
    });

    test('TaskModel should be created with all fields', () {
      final dueDate = DateTime(2024, 12, 31);
      final taskModel = TaskModel(
        id: '1',
        title: 'Test Task',
        description: 'Test Description',
        dueDate: dueDate,
        isCompleted: true,
      );

      expect(taskModel.dueDate, dueDate);
      expect(taskModel.isCompleted, true);
    });

    test('fromEntity should convert Task entity to TaskModel', () {
      final task = Task(
        id: '1',
        title: 'Test Task',
        description: 'Test Description',
        dueDate: DateTime(2024, 12, 31),
        isCompleted: true,
      );

      final taskModel = TaskModel.fromEntity(task);

      expect(taskModel.id, task.id);
      expect(taskModel.title, task.title);
      expect(taskModel.description, task.description);
      expect(taskModel.dueDate, task.dueDate);
      expect(taskModel.isCompleted, task.isCompleted);
    });

    test('toEntity should convert TaskModel to Task entity', () {
      final taskModel = TaskModel(
        id: '1',
        title: 'Test Task',
        description: 'Test Description',
        dueDate: DateTime(2024, 12, 31),
        isCompleted: true,
      );

      final task = taskModel.toEntity();

      expect(task.id, taskModel.id);
      expect(task.title, taskModel.title);
      expect(task.description, taskModel.description);
      expect(task.dueDate, taskModel.dueDate);
      expect(task.isCompleted, taskModel.isCompleted);
    });

    test('fromEntity and toEntity should be reversible', () {
      final originalTask = Task(
        id: '1',
        title: 'Test Task',
        description: 'Test Description',
        dueDate: DateTime(2024, 12, 31),
        isCompleted: true,
      );

      final taskModel = TaskModel.fromEntity(originalTask);
      final convertedTask = taskModel.toEntity();

      expect(convertedTask.id, originalTask.id);
      expect(convertedTask.title, originalTask.title);
      expect(convertedTask.description, originalTask.description);
      expect(convertedTask.dueDate, originalTask.dueDate);
      expect(convertedTask.isCompleted, originalTask.isCompleted);
    });
  });
}
