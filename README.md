# Picture Helper

An all-in-one, privacy-focused image utility app for Android & iOS, built with Flutter.
Compress, edit, crop, convert, remove backgrounds, build PDFs, and share — with most
processing done locally on-device.

See [`requirements.md`](requirements.md) for the full software requirements specification.

## Tech stack

| Area | Choice |
|------|--------|
| Framework | Flutter 3.44.6 (stable) · Dart 3.12.2 |
| SDK manager | [FVM](https://fvm.app) (pinned via `.fvmrc`) |
| State management | Riverpod (`flutter_riverpod`) |
| Routing | `go_router` |
| Architecture | Feature-based clean architecture (presentation / domain / data) |
| Min platforms | Android 10 (API 29) · iOS 15 |

## Getting started

This project pins its Flutter version with FVM. Run all Flutter/Dart commands through `fvm`:

```bash
# One-time: install the pinned Flutter SDK for this project
fvm install

# Fetch Dart dependencies
fvm flutter pub get

# Static analysis + tests
fvm flutter analyze
fvm flutter test

# Run on a connected device / emulator
fvm flutter run
```

## Project structure

```
lib/
├── main.dart              # Entry point (ProviderScope)
├── app/                   # App shell: app.dart, router.dart, theme.dart
├── core/                  # Cross-cutting: ads, analytics, constants, services, storage, utils
├── features/              # One folder per feature, each with presentation/domain/data
│   ├── compress/  crop/  edit/  convert/
│   ├── background_remove/  pdf/  history/
│   ├── settings/  share/  home/
├── shared/                # Reusable widgets, models, extensions
└── l10n/                  # Localization
```

## Status

Project scaffold: app shell, theming (light/dark, Material 3), routing, dependency wiring,
and a home screen listing the tools. **Builds and runs on Android** (verified as a debug
APK on device). Individual feature modules are not yet implemented.

The Android build pins a specific Gradle toolchain (AGP 8.9.1 / Gradle 8.11.1 /
Kotlin 2.3.20) because the default `flutter create` versions were too new for the plugins.
See [`CLAUDE.md`](CLAUDE.md) for the full rationale — do not upgrade these blindly.

Known caveats:
- **`file_picker` removed** from dependencies (pub resolved an ancient 3.0.4 that breaks the
  build); re-add a modern version when implementing file import (FR-001).
- **AdMob uses Google's test app ID** in the Android manifest; swap for the real ID before release.

Pending platform configuration (needed before the corresponding features run):
- Firebase (`google-services.json` / `GoogleService-Info.plist`) — analytics & crashlytics
- Google AdMob application IDs — advertising
