# AGENTS.md

## Project
- Flutter app `first_mobile_app` (Dart `^3.14.3`; verified with Flutter 3.50.3). README calls it a "recipe-finder app"; it is an early recipe app with a 3-tab shell (Home, Search, Favorites).
- Use the standalone Material package: `import 'package:material_ui/material_ui.dart';` — never `package:flutter/material.dart`. Mixing them creates incompatible `ThemeData` types (legacy `ThemeData` cannot be passed to `MaterialApp.theme`). If a third-party widget still needs the legacy package, bridge it with `MaterialUiCompatibilityBridge`.
- `lib/main.dart` runs `RecipeApp` from `lib/app.dart`; `MainShell` in the same file hosts `HomeScreen` and placeholder Search/Favorites tabs. Screens live in `lib/screens/`, widgets in `lib/widgets/`, models in `lib/models/`, API access in `lib/services/meal_api_service.dart`, and theme/tokens in `lib/theme/app_theme.dart`.
- `HomeScreen` fetches categories from TheMealDB via `MealApiService` in `initState`; dependencies are constructed directly (no injection yet).

## Commands
- `flutter analyze` — keep at 0 issues.
- `flutter test` — single test: `flutter test test/widget_test.dart --plain-name "<name>"`.
- CI (`.github/workflows/ci.yml`) runs format check, analyze, tests, and a debug APK build on PRs to `main`, pushes to `main`/`feature/**`, and manual dispatch; the APK is uploaded as a workflow artifact.

## Testing
- Widget tests pump `const RecipeApp()` directly (`test/widget_test.dart`); there is no `SharedPreferences` dependency. The current home-screen test checks static UI before the categories future resolves.
- `MealApiService.fetchCategories()` makes a live HTTP request to TheMealDB; mock or inject it before adding assertions that depend on loaded categories.

## Gotchas
- In `material_ui`, prefer non-deprecated `ColorScheme` fields (`surface`, `surfaceContainerHighest`) over `background`/`surfaceVariant`.
