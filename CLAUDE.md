# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a Flutter application using FVM (Flutter Version Manager) for version management.

## Development Setup

This project uses FVM to manage Flutter SDK versions. The pinned version is Flutter 3.38.1.

All Flutter commands should be prefixed with `fvm`:

```bash
fvm flutter pub get     # Install dependencies
fvm flutter run         # Run the app
fvm flutter build apk   # Build Android APK
fvm flutter build ios   # Build iOS
```

## Common Commands

```bash
fvm flutter analyze                    # Run static analysis (uses flutter_lints)
fvm flutter test                       # Run all tests
fvm flutter test test/widget_test.dart # Run a specific test file
```

## Project Structure

- `lib/` - Application source code, entry point is `main.dart`
- `test/` - Test files
- `android/` - Android platform-specific code
- `ios/` - iOS platform-specific code

## SDK Requirements

- Dart SDK: ^3.10.0
- Flutter: 3.38.1 (managed via FVM)
