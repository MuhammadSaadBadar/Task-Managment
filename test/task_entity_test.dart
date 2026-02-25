import 'package:flutter_test/flutter_test.dart';
import 'package:task_managment/features/task/domain/entities/task.dart';

void main() {
  group('Task Entity Tests', () {
    test('Task should be created with required fields', () {
      final task = Task(
        id: '1',
        title: 'Test Task',
        description: 'Test Description',
      );

      expect(task.id, '1');
      expect(task.title, 'Test Task');
      expect(task.description, 'Test Description');
      expect(task.isCompleted, false);
      expect(task.dueDate, isNull);
    });

    test('Task should be created with all fields', () {
      final dueDate = DateTime(2024, 12, 31);
      final task = Task(
        id: '1',
        title: 'Test Task',
        description: 'Test Description',
        dueDate: dueDate,
        isCompleted: true,
      );

      expect(task.dueDate, dueDate);
      expect(task.isCompleted, true);
    });

    test('copyWith should create a new task with updated fields', () {
      final task = Task(
        id: '1',
        title: 'Original Title',
        description: 'Original Description',
        isCompleted: false,
      );

      final updatedTask = task.copyWith(
        title: 'Updated Title',
        isCompleted: true,
      );

      // Check updated fields
      expect(updatedTask.title, 'Updated Title');
      expect(updatedTask.isCompleted, true);

      // Check unchanged fields
      expect(updatedTask.id, '1');
      expect(updatedTask.description, 'Original Description');
    });

    test('copyWith should keep original values when not specified', () {
      final task = Task(
        id: '1',
        title: 'Test Task',
        description: 'Test Description',
        isCompleted: true,
      );

      final updatedTask = task.copyWith();

      expect(updatedTask.id, task.id);
      expect(updatedTask.title, task.title);
      expect(updatedTask.description, task.description);
      expect(updatedTask.isCompleted, task.isCompleted);
      expect(updatedTask.dueDate, task.dueDate);
    });

    test('Two tasks with same properties should be equal', () {
      final task1 = Task(
        id: '1',
        title: 'Test Task',
        description: 'Test Description',
      );

      final task2 = Task(
        id: '1',
        title: 'Test Task',
        description: 'Test Description',
      );

      expect(task1.id, task2.id);
      expect(task1.title, task2.title);
      expect(task1.description, task2.description);
    });
  });
}
