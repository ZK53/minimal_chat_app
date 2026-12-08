# Minimal Chat App

A clean, real-time one-to-one chat application built with Flutter and Firebase. Minimal Chat App combines email/password authentication with Cloud Firestore–backed conversations in a deliberately minimal interface, available in hand-crafted light and dark themes.

**Stack:** Flutter · Dart · Firebase Authentication · Cloud Firestore · Provider

---

## Overview

Minimal Chat App is a mobile-first messaging application that focuses on the essentials. After registering or signing in, a user sees every other registered account and can open a private conversation with any of them. Messages are stored in Cloud Firestore and synchronised in real time, so both participants see new messages as they arrive.

The interface follows a restrained, monochrome design with a single accent colour reserved for outgoing messages. A global settings screen switches the entire application between light and dark themes, and a navigation drawer provides quick access to the home screen, settings, and logout.

The project is intended as a compact, readable reference for building an authenticated, real-time Flutter application on Firebase.

---

## Screenshots

Every implemented screen is shown below in both themes. Images are displayed at a fixed width while preserving their original aspect ratio.

### Login

Email and password sign-in, with a link to switch to account registration.

<table>
  <tr>
    <td align="center" width="50%">
      <img src="screenshots/login_light.png" alt="Login screen in light mode" width="260" />
      <br />
      <sub><b>Light Mode</b></sub>
    </td>
    <td align="center" width="50%">
      <img src="screenshots/login_dark.png" alt="Login screen in dark mode" width="260" />
      <br />
      <sub><b>Dark Mode</b></sub>
    </td>
  </tr>
</table>

### Create Account

Registration with email, password, and password confirmation.

<table>
  <tr>
    <td align="center" width="50%">
      <img src="screenshots/signup_light.png" alt="Create account screen in light mode" width="260" />
      <br />
      <sub><b>Light Mode</b></sub>
    </td>
    <td align="center" width="50%">
      <img src="screenshots/signup_dark.png" alt="Create account screen in dark mode" width="260" />
      <br />
      <sub><b>Dark Mode</b></sub>
    </td>
  </tr>
</table>

### Home

The list of registered users, excluding the signed-in account. Selecting a user opens a conversation.

<table>
  <tr>
    <td align="center" width="50%">
      <img src="screenshots/home_light.png" alt="Home screen in light mode" width="260" />
      <br />
      <sub><b>Light Mode</b></sub>
    </td>
    <td align="center" width="50%">
      <img src="screenshots/home_dark.png" alt="Home screen in dark mode" width="260" />
      <br />
      <sub><b>Dark Mode</b></sub>
    </td>
  </tr>
</table>

### Chat

A real-time conversation view with sender-aligned message bubbles and a message composer.

<table>
  <tr>
    <td align="center" width="50%">
      <img src="screenshots/chat_light.png" alt="Chat screen in light mode" width="260" />
      <br />
      <sub><b>Light Mode</b></sub>
    </td>
    <td align="center" width="50%">
      <img src="screenshots/chat_dark.png" alt="Chat screen in dark mode" width="260" />
      <br />
      <sub><b>Dark Mode</b></sub>
    </td>
  </tr>
</table>

### Navigation Drawer

Access to the home screen and settings, plus the logout action.

<table>
  <tr>
    <td align="center" width="50%">
      <img src="screenshots/drawer_light.png" alt="Navigation drawer in light mode" width="260" />
      <br />
      <sub><b>Light Mode</b></sub>
    </td>
    <td align="center" width="50%">
      <img src="screenshots/drawer_dark.png" alt="Navigation drawer in dark mode" width="260" />
      <br />
      <sub><b>Dark Mode</b></sub>
    </td>
  </tr>
</table>

### Settings

The theme control that switches the application between light and dark mode at runtime.

<table>
  <tr>
    <td align="center" width="50%">
      <img src="screenshots/settings_light.png" alt="Settings screen in light mode" width="260" />
      <br />
      <sub><b>Light Mode</b></sub>
    </td>
    <td align="center" width="50%">
      <img src="screenshots/settings_dark.png" alt="Settings screen in dark mode" width="260" />
      <br />
      <sub><b>Dark Mode</b></sub>
    </td>
  </tr>
</table>

---

## Features

### Authentication

- Email and password registration through Firebase Authentication.
- Client-side password confirmation check during registration.
- Email and password sign-in for existing accounts.
- Logout from the navigation drawer.
- Persistent session handling: `AuthGate` listens to Firebase auth state changes and routes the user to the home screen or the authentication flow accordingly.
- Authentication failures are surfaced to the user through an alert dialog on the login screen.

### Messaging

- Live list of registered users, sourced from the Firestore `Users` collection and filtered to exclude the current user.
- One-to-one conversations stored under a deterministic room ID built from both users' UIDs, sorted to keep the room consistent for both participants.
- Real-time message streaming with Cloud Firestore snapshots.
- Messages ordered chronologically by timestamp; the list is reversed so the newest message is visible when a conversation opens.
- Message bubbles aligned to the right for the current user and to the left for the other participant, with theme-aware colours.
- Loading and error states in both the user list and the chat view, plus an empty-conversation message in chat.

### Interface & Theming

- Shared, reusable widgets for buttons, text fields, user tiles, chat bubbles, and the drawer.
- Manually defined light and dark `ThemeData`, applied across all screens.
- Instant light/dark switching from the settings screen using `Provider` and a `CupertinoSwitch`.
- Drawer-based navigation between home and settings.

---

## Tech Stack

| Area | Technology |
| --- | --- |
| Framework | Flutter (stable) |
| Language | Dart — SDK constraint `^3.11.4` |
| Authentication | Firebase Authentication (email/password) |
| Database | Cloud Firestore |
| App-wide state | `provider` with `ChangeNotifier` (`ThemeProvider`) |
| Async UI state | Flutter `StreamBuilder` over Firestore and Firebase Auth streams |
| Navigation | Imperative `Navigator` with `MaterialPageRoute`; `AuthGate` for auth-based routing |
| Icons | `cupertino_icons` (plus Material icons) |
| Linting | `flutter_lints` |
| Platform targets | Android, iOS, macOS, web, and Windows Firebase configuration; Linux project scaffold only |

The lockfile was resolved with Flutter 3.47.7 (stable) and Dart 3.13.5, and declares a minimum of Flutter 3.44.0.

### Key Packages

| Package | Role |
| --- | --- |
| `firebase_core` | Firebase initialisation |
| `firebase_auth` | Account creation, sign-in, sign-out, and auth state |
| `cloud_firestore` | User directory, chat rooms, and message storage |
| `provider` | Theme state shared across the widget tree |
| `cupertino_icons` | Cupertino icon assets |

---

## Architecture

The app uses a lightweight, layered structure built around Firebase services. There is no repository layer or code generation; Firebase SDKs are accessed directly through dedicated service classes, and screens consume those services through Flutter's reactive widgets.

```text
main.dart
  ├── Firebase.initializeApp(...)
  ├── ChangeNotifierProvider<ThemeProvider>
  └── MaterialApp
        └── AuthGate
              ├── signed in  → HomePage ──→ ChatPage
              │                   └── MyDrawer ──→ SettingsPage
              └── signed out → LoginOrRegister
                                  ├── LoginPage
                                  └── RegisterPage
```

### Layers and Responsibilities

| Layer | Components | Responsibility |
| --- | --- | --- |
| Entry point | `main.dart`, `firebase_options.dart` | Initialise Firebase, install the theme provider, and start the app. |
| Routing & authentication | `AuthGate`, `LoginOrRegister` | React to Firebase auth state and choose between the authenticated app and the login/register flow. |
| Services | `AuthService`, `ChatService` | Encapsulate Firebase Authentication and Firestore access: account operations, user documents, room IDs, message reads, and writes. |
| State management | `ThemeProvider` | A `ChangeNotifier` that owns the active `ThemeData` and notifies listeners when the theme changes. |
| Presentation | `pages/` | Screen-level widgets for login, registration, home, chat, and settings. |
| Reusable UI | `components/` | Stateless shared widgets for chat bubbles, buttons, text fields, user tiles, and the drawer. |
| Model | `Message` | Message payload with sender, receiver, content, and timestamp, plus conversion to a Firestore map. |
| Theming | `light_mode.dart`, `dark_mode.dart` | Central `ThemeData` definitions driven by Material `ColorScheme` values. |

### Data Flow

1. `main.dart` initialises Firebase and starts `AuthGate`.
2. `AuthGate` subscribes to `FirebaseAuth.instance.authStateChanges()` and renders the home screen or the login/register flow.
3. `HomePage` streams documents from the `Users` collection through `ChatService.getUsersStream()`.
4. Selecting a user pushes `ChatPage` with the receiver's ID and email.
5. `ChatPage` streams messages from `chat_rooms/{roomID}/messages`, ordered by timestamp, and sends new messages through `ChatService.sendMessage()`.
6. `SettingsPage` toggles `ThemeProvider`, which rebuilds `MaterialApp` with the selected theme.

---

## Project Structure

```text
minimal_chat_app/
├── lib/
│   ├── main.dart                     # App bootstrap, Firebase init, theme provider
│   ├── firebase_options.dart         # Generated FlutterFire platform options
│   ├── components/
│   │   ├── chat_bubble.dart          # Theme-aware message bubble
│   │   ├── my_button.dart            # Shared primary button
│   │   ├── my_drawer.dart            # Home, settings, and logout drawer
│   │   ├── my_textfield.dart         # Themed text input
│   │   └── user_tile.dart            # User row in the home list
│   ├── models/
│   │   └── message.dart              # Message model and Firestore mapping
│   ├── pages/
│   │   ├── chat_page.dart            # Conversation view and composer
│   │   ├── home_page.dart            # Registered users list
│   │   ├── login_page.dart           # Email/password sign-in
│   │   ├── register_page.dart        # Account creation
│   │   └── settings_page.dart        # Dark mode toggle
│   ├── services/
│   │   ├── auth/
│   │   │   ├── auth_gate.dart        # Auth-based routing
│   │   │   ├── auth_service.dart     # Firebase Auth and user documents
│   │   │   └── login_or_register.dart # Switches login and registration
│   │   └── chat/
│   │       └── chat_service.dart     # Users, rooms, and messages
│   └── themes/
│       ├── dark_mode.dart            # Dark ThemeData
│       ├── light_mode.dart           # Light ThemeData
│       └── theme_provider.dart       # Theme ChangeNotifier
├── screenshots/                      # Light and dark screenshots used above
├── test/
│   └── widget_test.dart              # Default Flutter widget test
├── android/ · ios/ · macos/ · web/ · windows/ · linux/
├── firebase.json                     # FlutterFire project configuration
├── analysis_options.yaml             # flutter_lints configuration
└── pubspec.yaml                      # Dependencies and project metadata
```

---

## Getting Started

### Prerequisites

- Flutter 3.44.0 or newer on the stable channel, with a compatible Dart SDK. The lockfile was resolved with Flutter 3.47.7 and Dart 3.13.5.
- A platform toolchain for your target, such as Android Studio, Xcode, or a modern browser.
- A Firebase project if you intend to use your own backend configuration.

### Clone and Run

```bash
git clone https://github.com/ZK53/minimal_chat_app.git
cd minimal_chat_app
flutter pub get
flutter run
```

The repository includes generated Firebase configuration, so the app can start without creating environment files. To connect it to your own Firebase project, follow the configuration steps below.

---

## Configuration

### Firebase

The app requires a Firebase project with **Email/Password** authentication enabled and a **Cloud Firestore** database.

Firebase client options are generated by the FlutterFire CLI and stored in `lib/firebase_options.dart`, with additional platform configuration in `firebase.json` and `android/app/google-services.json`. Configuration is included for Android, iOS, macOS, web, and Windows. Linux is not configured and throws an unsupported-platform error from `firebase_options.dart`.

To use your own Firebase project, install the FlutterFire CLI and regenerate the configuration:

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

Then, in the Firebase console:

1. Enable **Authentication → Sign-in method → Email/Password**.
2. Create a **Cloud Firestore** database.
3. Make sure the generated configuration replaces the existing options and platform files.

No `.env` file or custom environment variables are used by the application.

### Firestore Data Model

| Path | Fields |
| --- | --- |
| `Users/{uid}` | `uid`, `email` |
| `chat_rooms/{sortedUidA_sortedUidB}/messages/{messageId}` | `senderID`, `senderEmail`, `recieverID`, `message`, `timestamp` |

The room ID is formed by sorting both participants' UIDs and joining them with an underscore, producing the same room path for either participant. The field name `recieverID` reflects the spelling used in the application code.

### Security Notes

Firestore security rules are **not** included in this repository. Before deploying or sharing the app, configure rules in the Firebase console that restrict reads and writes to authenticated users and to conversations they participate in. Do not commit private credentials or service-account keys.

---

## Future Improvements

The following items are **not implemented** in the current version and are listed as potential directions:

- Form-based validation using `TextFormField` validators, including inline field errors.
- More robust handling of Firebase Authentication error codes and failed registration requests.
- Password reset and email verification flows.
- User display names, avatars, and user search.
- Message timestamps, read receipts, and typing indicators.
- Image and file attachments.
- Pagination or lazy loading for long message histories.
- Persisting the selected theme across app restarts.
- Push notifications through Firebase Cloud Messaging.
- Automated tests, replacing the default counter widget test with tests for authentication and chat flows.
- Firestore security rules and a documented deployment checklist.
- A repository layer to further separate Firebase access from application services.
