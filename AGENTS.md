# AGENTS.md

## Project
- Flutter app `first_mobile_app` (Dart `^3.14.3`; verified with Flutter 3.50.3). README calls it a "recipe-finder app", but the app is still an early scaffold.
- Use the standalone Material package: `import 'package:material_ui/material_ui.dart';` — never `package:flutter/material.dart`. Mixing them creates incompatible `ThemeData` types (legacy `ThemeData` cannot be passed to `MaterialApp.theme`). If a third-party widget still needs the legacy package, bridge it with `MaterialUiCompatibilityBridge`.
- Entry point is `lib/main.dart` (`MyApp` → `HomeScreen`); theme and design tokens live in `lib/theme/app_theme.dart`. `lib/app.dart` is empty and unused.

## Commands
- `flutter analyze` — currently clean; keep it at 0 issues.
- `flutter test` — single test: `flutter test test/widget_test.dart --plain-name "<name>"`.

## Gotchas
- `test/widget_test.dart` is still the default counter test and fails because the current UI has no `0`/`1` counter text. Replace it when updating the home screen rather than treating the failure as a regression.
- In `material_ui`, prefer non-deprecated `ColorScheme` fields (`surface`, `surfaceContainerHighest`) over `background`/`surfaceVariant`.
