# todo_task — API Driven White-Label To-Do App (Flutter + BLoC)

This project is a Flutter To-Do application where the **UI, theme, and feature visibility are controlled by a JSON configuration** (simulating an API response).

The goal of this project is to build a **white-label ready app** that can change branding, UI, and behavior without modifying core code.

The app uses **Flutter BLoC** for state management and follows a modular architecture so it can scale easily in the future.

---

## Overview

This app demonstrates:

- API-driven UI architecture
- Dynamic theming
- Feature toggling from config
- Clean BLoC state management
- Modular folder structure
- Modern Flutter UI patterns

Everything visible in the app is controlled through JSON config.

---

## API-Driven Configuration

Instead of hardcoding UI and theme, the app loads a mock JSON config that defines:

- App name & application ID
- Theme mode (light / dark)
- Primary, secondary, background colors
- Show/hide UI components
  - search bar
  - filters
  - add button
- Filter options list
- Custom dynamic buttons with actions

This simulates how a real production app would load remote configuration.

Mock config file:

```
lib/data/mock/mock_config_api.dart
```

---

## To-Do Features

The app includes full task management:

- Add new tasks
- Edit tasks
- Delete tasks
- Mark tasks completed / uncompleted
- Search tasks
- Filter tasks (all / active / completed)

Important behavior:

UI components only appear if enabled in config.

Examples:

- Search disabled in JSON → search UI hidden
- Filters disabled → filter chips hidden
- Add button disabled → FAB hidden

So the UI is fully controlled by configuration.

---

## White-Label Theming

Theme is generated dynamically from config:

- Colors are read from JSON
- Material 3 color scheme built at runtime
- Light / dark mode comes from config
- User can override theme at runtime

This makes the app reusable for multiple brands or clients.

---

## Dynamic Components

The JSON config can define custom buttons:

Example:

```
{ "label": "Clear Done", "action": "clear_completed" }
{ "label": "Help", "action": "show_help" }
```

These buttons are rendered dynamically and handled through an action router.

This allows adding new UI actions without changing the core layout.

---

## State Management

The app uses both Cubit and Bloc.

### ConfigCubit

Handles app configuration:

- Load JSON config
- Store parsed AppConfig
- Runtime theme switching

Files:

```
presentation/cubit/config_cubit.dart
presentation/cubit/config_state.dart
```

---

### TodoBloc

Handles all task logic:

- Add / edit / delete
- Toggle completion
- Search updates
- Filter updates
- Clear completed

Files:

```
presentation/bloc/todo_bloc.dart
presentation/bloc/todo_event.dart
presentation/bloc/todo_state.dart
```

---

## Plugins Used

```
flutter_bloc: ^8.1.6
equatable: ^2.0.5
flutter_slidable: ^3.1.0
flutter_speed_dial: ^7.0.0
cherry_toast: ^1.11.0
```

- flutter_bloc → state management
- equatable → efficient state comparison
- flutter_slidable → swipe actions for tasks
- flutter_speed_dial → multi-action floating button
- cherry_toast → modern toast notifications

---

## Project Structure

```
lib/
 ├── core/          # shared utilities
 ├── data/          # mock API config
 ├── domain/        # models
 ├── presentation/  # UI + Bloc/Cubit
```

This separation keeps logic clean and scalable.

---

## Why this project exists

This project was built to demonstrate:

- White-label architecture
- Config-driven UI
- Clean BLoC usage
- Scalable Flutter structure
- Real-world production patterns

It is designed to be extended easily for real apps.

---

## Future Improvements

- Real API integration
- Persistent storage (Hive / SQLite)
- User accounts
- Cloud sync
- Push notifications
- Multi-brand config system

---

**Author:** Sumit Sharma  
Flutter Developer