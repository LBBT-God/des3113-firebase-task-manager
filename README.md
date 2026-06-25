# My Task Manager (DES3113 Lab Test)

A simple Flutter mobile app where each user can **register, login, logout**, and
manage their **own** task list using **Firebase Authentication** and
**Cloud Firestore**.

> Built for the DES3113 lab assignment. Every signed-in user only sees and
> manages the tasks they created.

---

## Features

| Requirement | Where it lives |
|-------------|----------------|
| Register (email + password) | `lib/screens/register_screen.dart` + `AuthService.register` |
| Login (email + password) | `lib/screens/login_screen.dart` + `AuthService.login` |
| Logout | App bar button on Task List + `AuthService.logout` |
| Empty-field validation | Form validators on every screen |
| **Create** task | `lib/screens/add_task_screen.dart` + `TaskService.addTask` |
| **Read** task list (per user) | `lib/screens/task_list_screen.dart` + `TaskService.watchTasks` |
| **Update** task | `lib/screens/edit_task_screen.dart` + `TaskService.updateTask` |
| **Delete** task | Delete button on Task List + `TaskService.deleteTask` |

### Firestore data model

Collection: **`tasks`** — one document per task:

| Field | Type | Description |
|-------|------|-------------|
| `title` | string | Task title entered by the user |
| `description` | string | Short task description |
| `createdAt` | timestamp | When the task was created (server time) |
| `uid` | string | Owner's user id — used so each user only sees their own tasks |

---

## Project structure

```
lib/
  main.dart                 # Firebase init + AuthGate (routes to login / task list)
  firebase_options.dart     # PLACEHOLDER - regenerate with flutterfire configure
  models/
    task.dart               # Task model (Firestore <-> Dart)
  services/
    auth_service.dart       # Firebase Authentication wrapper
    task_service.dart       # Firestore CRUD operations
  screens/
    login_screen.dart       # Login Screen
    register_screen.dart    # Register Screen
    task_list_screen.dart   # Task List Screen (Read + Delete + Logout)
    add_task_screen.dart    # Add Task Screen (Create)
    edit_task_screen.dart   # Edit Task Screen (Update)
```

---

## Setup — run this on your own machine

### 1. Prerequisites
- Flutter SDK installed (`flutter --version`)
- A Google account for Firebase
- An Android emulator / device (or Chrome for web)

### 2. Get dependencies
```bash
flutter pub get
```

### 3. Firebase setup (REQUIRED — the app will not run without this)

The included `lib/firebase_options.dart` is a placeholder. Connect the app to
**your own** Firebase project:

```bash
# Install the FlutterFire CLI (one time)
dart pub global activate flutterfire_cli

# (If the `flutterfire` command is not found, also install the Firebase CLI:
#  npm install -g firebase-tools  &&  firebase login )

# From the project root, link the app to a Firebase project:
flutterfire configure
```

`flutterfire configure` will:
- let you create or pick a Firebase project,
- register the Android/iOS/web apps,
- generate a real `lib/firebase_options.dart`,
- and add `android/app/google-services.json` automatically.

### 4. Enable the Firebase services (in the Firebase Console)
1. **Authentication → Sign-in method → Email/Password → Enable.**
2. **Firestore Database → Create database** (start in *test mode* for the lab,
   or use the rules below for proper per-user security).

### 5. Run the app
```bash
flutter run
```

---

## Recommended Firestore security rules (per-user access)

In the Firebase Console → Firestore → Rules, this makes sure each user can only
read/write their own tasks:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /tasks/{taskId} {
      allow read, delete, update: if request.auth != null
                                  && resource.data.uid == request.auth.uid;
      allow create: if request.auth != null
                    && request.resource.data.uid == request.auth.uid;
    }
  }
}
```

> If you use these rules, the Task List query (`where('uid', isEqualTo: uid)`)
> already matches them. For a quick demo you may instead start Firestore in
> *test mode*, but the rules above are safer.

---

## App flow

```
Start App -> Login or Register -> Task List -> Add / Edit / Delete Task -> Logout
```

## Submission checklist
- [ ] `flutterfire configure` run with your own Firebase project
- [ ] Email/Password auth enabled in Firebase Console
- [ ] Firestore database created
- [ ] App runs and Create / Read / Update / Delete all work
- [ ] Code pushed to a **public** GitHub repository
- [ ] Screenshots taken (login, register, task list, add, edit) for the Word submission
