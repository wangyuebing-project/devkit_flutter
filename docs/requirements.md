# DevKit Flutter Requirements

## 1. Project Overview

DevKit Flutter is a local-first developer toolbox built with Flutter. The first version targets Flutter Web, so it can run in Chrome without Android Studio, Xcode, or a backend service.

The project is intended as a portfolio project for demonstrating Flutter UI development, modular tool architecture, local state management, responsive layout, and practical developer-product thinking.

## 2. Target Users

- Frontend developers who frequently handle JSON, timestamps, encoding, colors, and regular expressions.
- Developers who want lightweight tools that can run locally in the browser.
- Interviewers or recruiters reviewing a complete Flutter project with clear product scope and engineering structure.

## 3. Product Goals

- Provide common developer utilities in one clean interface.
- Work fully offline after the app loads.
- Support desktop and mobile-width browser layouts.
- Keep each tool independent and easy to extend.
- Make the codebase readable enough to discuss in interviews.

## 4. Non-Goals

- No backend service in the first version.
- No user account system.
- No cloud sync.
- No native Android or iOS packaging in the first milestone.
- No complex plugin system before the MVP is stable.

## 5. MVP Feature Scope

### 5.1 JSON Formatter

Users can paste JSON text and format it into readable indentation.

Required behavior:

- Format valid JSON.
- Show clear error messages for invalid JSON.
- Support compact output.
- Support copy-to-clipboard.
- Preserve input until the user clears it.

### 5.2 Timestamp Converter

Users can convert timestamps and human-readable date strings.

Required behavior:

- Convert Unix seconds to local datetime.
- Convert Unix milliseconds to local datetime.
- Convert datetime input to Unix seconds and milliseconds.
- Show current timestamp.
- Support one-click copy.

### 5.3 Base64 Encoder / Decoder

Users can encode plain text to Base64 and decode Base64 back to text.

Required behavior:

- Encode UTF-8 text.
- Decode valid Base64 text.
- Show validation errors for invalid Base64.
- Support copy and clear actions.

### 5.4 URL Encoder / Decoder

Users can encode and decode URL strings.

Required behavior:

- Encode full text with percent-encoding.
- Decode percent-encoded text.
- Handle malformed input safely.
- Support copy and clear actions.

### 5.5 Regex Tester

Users can test regular expressions against sample text.

Required behavior:

- Input regex pattern and sample text.
- Highlight or list matches.
- Show match count.
- Show errors for invalid regex patterns.
- Support common flags where Flutter Web allows them.

### 5.6 Color Converter

Users can convert colors between common formats.

Required behavior:

- Input HEX color.
- Convert to RGB.
- Convert to HSL if feasible in MVP.
- Preview color swatch.
- Support copy for each output value.

## 6. Nice-To-Have Features

- Dark mode and light mode.
- Recent tool history stored locally.
- Favorite tools.
- Import/export tool data as JSON.
- Keyboard shortcuts for run, copy, clear.
- GitHub Pages deployment.
- Android build after Android SDK is installed.

## 7. Information Architecture

The app uses a two-level structure:

- Main shell: navigation, theme switch, tool search, responsive layout.
- Tool modules: independent pages or panels for each utility.

Recommended first navigation:

- JSON
- Timestamp
- Base64
- URL
- Regex
- Color

## 8. UX Requirements

- The first screen should be the actual toolbox, not a marketing landing page.
- Desktop layout should use a sidebar or rail navigation.
- Mobile layout should use bottom navigation or a compact drawer.
- Text inputs must be large enough for real developer data.
- Errors should be specific and actionable.
- Copy actions should provide visible feedback.
- Tool output should never resize the whole layout unexpectedly.

## 9. Technical Requirements

Recommended stack:

- Flutter 3.44.0
- Dart 3.12.0
- Flutter Web as the first target
- `go_router` for routing after multiple tool pages exist
- `provider` or `riverpod` for state management
- `shared_preferences` or local browser storage for lightweight local persistence

Suggested project structure:

```text
lib/
  app/
    app.dart
    router.dart
    theme.dart
  features/
    json_formatter/
    timestamp_converter/
    base64_codec/
    url_codec/
    regex_tester/
    color_converter/
  shared/
    widgets/
    utils/
    services/
```

## 10. Data Storage

The MVP can start without persistent storage. Local persistence can be added for:

- Last input per tool.
- Recently copied outputs.
- Theme preference.
- Favorite tools.

No personal or sensitive data should be sent to any server.

## 11. Quality Requirements

- Run `flutter analyze` before every commit.
- Add unit tests for pure conversion logic.
- Keep UI and conversion logic separated.
- Avoid network dependency for core tools.
- Keep README updated with screenshots and run instructions.

## 12. Milestones

### Milestone 1: Project Foundation

- Create Flutter project.
- Set up routing or basic navigation.
- Set up theme system.
- Build responsive app shell.
- Add README and requirements document.

### Milestone 2: Core Tools

- Implement JSON Formatter.
- Implement Timestamp Converter.
- Implement Base64 Encoder / Decoder.
- Implement URL Encoder / Decoder.

### Milestone 3: Portfolio Polish

- Implement Regex Tester.
- Implement Color Converter.
- Add empty, error, and success states.
- Add copy feedback.
- Add screenshots to README.

### Milestone 4: Deployment

- Build Flutter Web.
- Deploy to GitHub Pages.
- Add online demo link to README.
- Add roadmap for Android packaging.

## 13. Interview Talking Points

- Why Flutter Web was chosen first for a low-spec development machine.
- How each tool is isolated as a feature module.
- How pure conversion logic is tested separately from UI.
- How responsive layout is handled across desktop and mobile browser widths.
- How the project can later expand to Android without changing the core business logic.

