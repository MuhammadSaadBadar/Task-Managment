import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:task_managment/features/task/domain/entities/task.dart';
import 'package:task_managment/features/task/domain/repositories/task_repository.dart';
import 'package:task_managment/features/task/presentation/controllers/task_controller.dart';

// Mock class for TaskRepository
class MockTaskRepository extends Mock implements TaskRepository {}

// Fake class for Task to register fallback value
class FakeTask extends Fake implements Task {}

void main() {
  late MockTaskRepository mockRepository;
  late TaskController controller;

  setUpAll(() {
    // Register fallback value for Task
    registerFallbackValue(FakeTask());
  });

  setUp(() {
    mockRepository = MockTaskRepository();
    controller = TaskController(mockRepository);
  });

  group('TaskController Tests', () {
    final testTasks = [
      Task(
        id: '1',
        title: 'Task 1',
        description: 'Description 1',
        isCompleted: false,
      ),
      Task(
        id: '2',
        title: 'Task 2',
        description: 'Description 2',
        isCompleted: true,
      ),
      Task(
        id: '3',
        title: 'Task 3',
        description: 'Description 3',
        isCompleted: false,
      ),
    ];

    test('loadTasks should fetch tasks from repository', () async {
      // Arrange
      when(() => mockRepository.getTasks()).thenAnswer((_) async => testTasks);

      // Act
      await controller.loadTasks();

      // Assert
      expect(controller.filteredTasks.length, 3);
      verify(() => mockRepository.getTasks()).called(1);
    });

    test('addTask should add task to repository and local list', () async {
      // Arrange
      final newTask = Task(
        id: '4',
        title: 'New Task',
        description: 'New Description',
      );

      when(() => mockRepository.addTask(any())).thenAnswer((_) async {});

      // Act
      await controller.addTask(newTask);

      // Assert
      verify(() => mockRepository.addTask(newTask)).called(1);
    });

    test(
      'updateTask should update task in repository and local list',
      () async {
        // Arrange
        final updatedTask = testTasks[0].copyWith(title: 'Updated Title');

        when(() => mockRepository.updateTask(any())).thenAnswer((_) async {});

        // Pre-load tasks
        when(
          () => mockRepository.getTasks(),
        ).thenAnswer((_) async => testTasks);
        await controller.loadTasks();

        // Act
        await controller.updateTask(updatedTask);

        // Assert
        verify(() => mockRepository.updateTask(updatedTask)).called(1);
      },
    );

    test(
      'deleteTask should delete task from repository and local list',
      () async {
        // Arrange
        when(
          () => mockRepository.getTasks(),
        ).thenAnswer((_) async => testTasks);
        await controller.loadTasks();

        when(() => mockRepository.deleteTask(any())).thenAnswer((_) async {});

        // Act
        await controller.deleteTask('1');

        // Assert
        verify(() => mockRepository.deleteTask('1')).called(1);
      },
    );

    test('toggleTaskStatus should toggle completion status', () async {
      // Arrange
      final task = testTasks[0];

      when(() => mockRepository.getTasks()).thenAnswer((_) async => [task]);
      await controller.loadTasks();

      when(() => mockRepository.updateTask(any())).thenAnswer((_) async {});

      // Act
      await controller.toggleTaskStatus(task);

      // Assert - verify updateTask was called with any task
      verify(() => mockRepository.updateTask(any())).called(1);
    });

    test('filteredTasks should return all tasks when filter is all', () async {
      // Arrange
      when(() => mockRepository.getTasks()).thenAnswer((_) async => testTasks);
      await controller.loadTasks();
      controller.setFilter(TaskFilter.all);

      // Act
      final filtered = controller.filteredTasks;

      // Assert
      expect(filtered.length, 3);
    });

    test(
      'filteredTasks should return only completed tasks when filter is completed',
      () async {
        // Arrange
        when(
          () => mockRepository.getTasks(),
        ).thenAnswer((_) async => testTasks);
        await controller.loadTasks();
        controller.setFilter(TaskFilter.completed);

        // Act
        final filtered = controller.filteredTasks;

        // Assert
        expect(filtered.length, 1);
        expect(filtered.first.isCompleted, true);
      },
    );

    test(
      'filteredTasks should return only pending tasks when filter is pending',
      () async {
        // Arrange
        when(
          () => mockRepository.getTasks(),
        ).thenAnswer((_) async => testTasks);
        await controller.loadTasks();
        controller.setFilter(TaskFilter.pending);

        // Act
        final filtered = controller.filteredTasks;

        // Assert
        expect(filtered.length, 2);
        expect(filtered.every((task) => !task.isCompleted), true);
      },
    );

    test('filteredTasks should filter by search query', () async {
      // Arrange
      when(() => mockRepository.getTasks()).thenAnswer((_) async => testTasks);
      await controller.loadTasks();
      controller.setSearchQuery('Task 1');

      // Act
      final filtered = controller.filteredTasks;

      // Assert
      expect(filtered.length, 1);
      expect(filtered.first.title, 'Task 1');
    });

    test('setFilter should change filter value', () {
      // Act
      controller.setFilter(TaskFilter.completed);

      // Assert
      expect(controller.filter.value, TaskFilter.completed);
    });

    test('setSearchQuery should change search query value', () {
      // Act
      controller.setSearchQuery('test query');

      // Assert
      expect(controller.searchQuery.value, 'test query');
    });
  });
}
