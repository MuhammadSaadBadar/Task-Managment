# Task Management App

A simple Task Management App built with Flutter demonstrating Clean Architecture, GetX state management, and Hive local database.

## Features

### Core Features (CRUD)
- ✅ Create new tasks with title, description, and optional due date
- ✅ View list of all tasks
- ✅ Update/edit existing tasks
- ✅ Delete tasks with confirmation
- ✅ Mark tasks as completed/incomplete

### Bonus Features
- ✅ Filter tasks (All / Completed / Pending)
- ✅ Search tasks by title or description
- ✅ Data persistence with local database

## Project Setup

### Prerequisites
- Flutter SDK (version 3.x or higher)
- Dart SDK
- Android Studio / VS Code

### Installation

1. Clone the repository:
```
bash
git clone <repository-url>
cd task_managment
```

2. Install dependencies:
```
bash
flutter pub get
```

3. Generate Hive adapters (if needed):
```
bash
flutter pub run build_runner build
```

4. Run the app:
```
bash
flutter run
```

### Building APK

For Android:
```
bash
flutter build apk --release
```

APK will be generated at `build/app/outputs/flutter-apk/app-release.apk`

## Architecture

This project follows **Clean Architecture** principles with three distinct layers:

```
lib/
├── main.dart                          # App entry point
├── core/
│   └── utils/                         # Utility classes
└── features/
    └── task/
        ├── data/                      # Data Layer
        │   ├── models/               # Hive data models
        │   └── repositories/         # Repository implementations
        ├── domain/                   # Domain Layer
        │   ├── entities/             # Business entities
        │   └── repositories/         # Repository interfaces
        └── presentation/             # Presentation Layer
            ├── controllers/          # GetX controllers
            ├── pages/                 # Screen widgets
            └── widgets/              # Reusable UI components
```

### Layer Responsibilities

1. **Domain Layer** (Core Business Logic)
   - `Task` entity: Pure Dart class representing task data
   - `TaskRepository` interface: Abstract contract for data operations

2. **Data Layer** (Data Access)
   - `TaskModel`: Hive-compatible model with TypeAdapter
   - `TaskRepositoryImpl`: Concrete implementation using Hive

3. **Presentation Layer** (UI)
   - `TaskController`: GetX controller for state management
   - Pages: TaskListScreen, AddEditTaskScreen
   - Widgets: TaskTile

## Packages Used

| Package | Version | Purpose |
|---------|---------|---------|
| `get` | ^4.6.6 | State management, dependency injection, navigation |
| `hive` | ^2.2.3 | Local NoSQL database |
| `hive_flutter` | ^1.1.0 | Hive Flutter integration |
| `path_provider` | ^2.1.2 | Access to file system paths |
| `intl` | ^0.19.0 | Date formatting |
| `uuid` | ^4.4.0 | Unique ID generation |

### Dev Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `hive_generator` | ^2.0.1 | Code generation for Hive TypeAdapters |
| `build_runner` | ^2.4.8 | Build system for code generation |
| `mocktail` | ^1.0.4 | Mocking library for unit tests |

## Why These Packages?

- **GetX**: Chosen as preferred state management. Provides reactive state, dependency injection, and route management with minimal boilerplate.
- **Hive**: Fast, lightweight NoSQL database perfect for Flutter. No native dependencies, simple API, and excellent performance.
- **UUID**: Ensures unique task IDs for proper CRUD operations.

## Screenshots

The app includes:
- Task list with search bar and filter chips
- Floating action button to add new tasks
- Swipeable task cards with edit/delete options
- Date picker for due dates
- Completion checkboxes with visual feedback

## Testing

Run unit tests:
```
bash
flutter test
```

Run widget tests:
```
bash
flutter test widget_test.dart
```

## License

This project is available for educational purposes.
