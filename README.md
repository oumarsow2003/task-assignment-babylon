# Firebase Login Demo (Flutter)

## Approach
- One form for both flows (sign up / sign in) with simple validation.
- Centralized auth logic in a tiny service; UI stays lean.
- After auth, a stream gate (`authStateChanges`) decides between Login and Home.
- On sign-up, the user’s `displayName` is set.

## How to run (everything already installed)

1) Install deps:
```bash
flutter pub get

# Web
flutter run -d chrome

# Android (emulator or device)
flutter run -d android

# iOS (Simulator)
open -a Simulator
flutter run -d ios

# macOS
flutter run -d macos
