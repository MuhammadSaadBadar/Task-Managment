import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'features/task/data/models/task_model.dart';
import 'features/task/data/repositories/task_repository_impl.dart';
import 'features/task/presentation/controllers/task_controller.dart';
import 'features/task/presentation/pages/task_list_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();

  // Register Adapters
  Hive.registerAdapter(TaskModelAdapter());

  // Open Box
  final taskBox = await Hive.openBox<TaskModel>('tasks');

  // Dependency Injection
  final taskRepository = TaskRepositoryImpl(taskBox);
  Get.put(TaskController(taskRepository));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Task Manager',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(centerTitle: true, elevation: 2),
      ),
      home: const TaskListScreen(),
    );
  }
}
