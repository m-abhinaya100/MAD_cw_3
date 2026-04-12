# Task Manager (CSC 4360 — CW-03)

Flutter task list with **Firebase Firestore** real-time sync, **nested subtasks**, full **CRUD**, and **StatefulWidget**-driven local UI (search field, controllers, `setState` where the stream does not apply).

## Prerequisites

- [Flutter](https://docs.flutter.dev/get-started/install) (stable), Android SDK for APK builds
- A [Firebase](https://console.firebase.google.com) project with **Firestore** enabled (test rules OK for class work)

## Firebase setup (required)

1. Create a Firebase project and enable **Firestore** (start in **test mode** for development).
2. From this folder (`task_manager`), install and run FlutterFire:

   ```bash
   dart pub global activate flutterfire_cli
   flutterfire configure
   ```

   This **overwrites** `lib/firebase_options.dart` and generates **`android/app/google-services.json`** (and iOS/macOS files if selected). Replace the placeholder files committed for CI/classmates who only read code.

3. In the Firebase console, use rules appropriate for development only, for example:

   ```text
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /{document=**} {
         allow read, write: if true;
       }
     }
   }
   ```

   Tighten rules before any public release.

## Run

```bash
flutter pub get
flutter run
```

## Build APK

```bash
flutter build apk
```

Output: `build/app/outputs/flutter-apk/app-release.apk` (configure release signing for production).

## Project layout

| Path | Purpose |
|------|---------|
| `lib/models/task.dart` | `Task` with `toMap` / `fromMap` / `copyWith` |
| `lib/services/task_service.dart` | Firestore CRUD + `streamTasks()` |
| `lib/screens/task_list_screen.dart` | Input row, search, `StreamBuilder` |
| `lib/widgets/task_card.dart` | Task row, expand/collapse, subtasks |
| `lib/main.dart` | Firebase init, offline persistence, themes |

## Enhanced features (assignment)

1. **Real-time search** — Filter tasks by title as you type (client-side filter on the streamed list).
2. **Firestore offline persistence** — Enabled in `main.dart` via `Settings(persistenceEnabled: true)` so cached data is available when the network is poor or offline (still subject to Firestore cache rules).
3. **System light/dark theme** — `MaterialApp` uses `themeMode: ThemeMode.system` with matching light/dark `ThemeData`.

Document at least two of these in your course reflection/README as required.

## Known limitations

- Placeholder `firebase_options.dart` and `google-services.json` **will not talk to your real Firebase** until you run `flutterfire configure`.
- No user authentication; test-mode rules expose data to anyone with your config.
- Search is in-memory only (not a Firestore query); very large lists would need server-side search or pagination.

## Suggested commits

- `setup:` Flutter + Firebase deps + Gradle `google-services`
- `model:` Task model
- `service:` TaskService + stream
- `ui:` Task list screen + CRUD UI
- `subtasks:` Nested subtasks
- `polish:` Validation, loading/empty/error, enhanced features

## Reflection

Complete the reflection document (Word/PDF) per your assignment separately; it is not generated here.
