# Repository Guidelines

## Project Structure & Module Organization

This is a Flutter Web-first developer toolbox. Source code lives under `lib/`.

- `lib/main.dart`: application entry point.
- `lib/app/`: app shell, theme, tool registry, and app-level pages.
- `lib/features/`: one folder per tool, such as `json_formatter/`, `base64_codec/`, and `color_converter/`.
- `lib/shared/`: reusable models and widgets shared by tools.
- `test/`: unit and widget tests. Feature tests mirror `lib/features/`.
- `docs/`: product requirements, technical design, and implementation plan.
- `web/`: Flutter Web assets and entry files.

Do not commit generated folders such as `.dart_tool/` or `build/`.

## Build, Test, and Development Commands

Run locally in Chrome:

```bash
flutter run -d chrome
```

Format Dart files:

```bash
dart format lib test
```

Run static analysis:

```bash
flutter analyze
```

Run tests:

```bash
flutter test
```

Build a release web bundle:

```bash
flutter build web --release
```

## Coding Style & Naming Conventions

Use the Flutter lint rules configured by `flutter_lints`. Keep files focused and feature-scoped.

- Dart files use `snake_case.dart`.
- Widgets and classes use `PascalCase`.
- Private helpers use a leading underscore, such as `_runTest`.
- Feature folders should follow names like `json_formatter` or `timestamp_converter`.
- Keep conversion logic in `*_logic.dart`; keep UI in `*_page.dart`.

## Testing Guidelines

Use `flutter_test` for unit and widget tests. Add pure logic tests for every tool before or alongside UI integration.

Test file naming:

- `test/features/<feature>/<feature>_logic_test.dart`
- Widget tests can live in `test/widget_test.dart` or under `test/shared/widgets/`.

Before handoff, run:

```bash
dart format lib test
flutter analyze
flutter test
```

## Commit & Pull Request Guidelines

Current history uses Conventional Commit style, for example:

- `docs: add implementation plan`
- `docs: add technical design`

Use short, scoped commit messages:

- `feat: add timestamp converter`
- `test: add base64 codec tests`
- `fix: handle malformed url decoding`

Pull requests should include a short summary, test results, screenshots for UI changes, and links to related issues or docs when relevant.

## Agent-Specific Instructions

Do not push to GitHub unless explicitly asked. After each completed development phase, stop and let the user verify locally with `flutter run -d chrome`.

