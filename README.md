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
and a home screen listing the tools. Individual feature modules are not yet implemented.

Pending platform configuration (needed before the corresponding features run):
- Firebase (`google-services.json` / `GoogleService-Info.plist`) — analytics & crashlytics
- Google AdMob application IDs — advertising
