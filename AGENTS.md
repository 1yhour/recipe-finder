# AGENTS.md

## Project
- Flutter app `first_mobile_app` (Dart `^3.14.3`; verified with Flutter 3.50.3). README calls it a "recipe-finder app", but the app is still an early scaffold.
- Use the standalone Material package: `import 'package:material_ui/material_ui.dart';` — never `package:flutter/material.dart`. Mixing them creates incompatible `ThemeData` types (legacy `ThemeData` cannot be passed to `MaterialApp.theme`). If a third-party widget still needs the legacy package, bridge it with `MaterialUiCompatibilityBridge`.
- `lib/main.dart` initializes `SharedPreferences` and runs `MyApp(prefs: prefs)` from `lib/app.dart`; screens live in `lib/screens/`; theme and design tokens live in `lib/theme/app_theme.dart`.

## Commands
- `flutter analyze` — keep at 0 issues.
- `flutter test` — single test: `flutter test test/widget_test.dart --plain-name "<name>"`.
- CI (`.github/workflows/ci.yml`) runs format check, analyze, tests, and a debug APK build on PRs to `main`, pushes to `main`/`feature/**`, and manual dispatch; the APK is uploaded as a workflow artifact.

## Testing
- Widget tests pump `MyApp`, which requires `SharedPreferences`; call `SharedPreferences.setMockInitialValues({})` and pass `await SharedPreferences.getInstance()` before pumping (see `test/widget_test.dart`).

## Gotchas
- In `material_ui`, prefer non-deprecated `ColorScheme` fields (`surface`, `surfaceContainerHighest`) over `background`/`surfaceVariant`.
