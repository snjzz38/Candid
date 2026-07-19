# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this is

"Picture Helper" (package `picture_helper`) — a cross-platform Flutter image-utility app
(compress, edit, crop, convert, background removal, PDF tools, share, history) targeting
Android & iOS. The full spec lives in `requirements.md`; it is the source of truth for
features (FR-xxx), monetization, and platform requirements. The app is currently a
**scaffold**: app shell + theming + routing + a home screen listing tools. Individual
feature modules under `lib/features/*` are empty (`presentation`/`domain`/`data` dirs only).

## Flutter is managed by FVM — always prefix commands with `fvm`

The Flutter SDK is pinned via `.fvmrc` (stable). A bare `flutter`/`dart` may be a different
version or absent. Use:

```bash
fvm flutter pub get
fvm flutter analyze
fvm flutter test                     # all tests
fvm flutter test test/widget_test.dart   # a single test file
fvm flutter run -d <deviceId>        # run on a device (see `fvm flutter devices`)
fvm flutter build apk --debug        # debug APK -> build/app/outputs/flutter-apk/app-debug.apk
```

The Android build needs Android Studio's bundled JDK; export before Gradle-backed commands:

```bash
export JAVA_HOME="/Applications/Android Studio.app/Contents/jbr/Contents/Home"
export ANDROID_HOME="$HOME/Library/Android/sdk"
```

## Android build is version-sensitive — do not "upgrade" these blindly

The machine's Android SDK is very new, so `flutter create` generated bleeding-edge Gradle
versions that break plugins. The working, deliberately-pinned combination in
`android/settings.gradle.kts`, `android/gradle/wrapper/gradle-wrapper.properties`, and
`android/gradle.properties` is:

- **AGP 8.9.1** — AGP 9 breaks Flutter's own Gradle plugin and old plugins; below 8.9.1 the
  AndroidX transitive deps refuse to build. This is a narrow working window.
- **Gradle 8.11.1** (AGP 8.9.1's minimum).
- **Kotlin 2.3.20** — must stay ≥ 2.3.0: the AdMob SDK (`play-services-ads`) ships Kotlin
  2.3.0 metadata that older Kotlin compilers reject.
- `kotlin.jvm.target.validation.mode=warning` — JDK is 21 but Java target is 17; this
  demotes the resulting per-plugin JVM-target mismatch from an error to a warning.
- `android.suppressUnsupportedCompileSdk=36` — Flutter's `compileSdk` (36) is newer than
  AGP 8.9.1 officially supports.

`android/app/build.gradle.kts` sets `minSdk = 29` (Android 10, per requirements §4).

## iOS build

CocoaPods is pinned to **1.11.3** (installed under `~/.gem/ruby/2.6.0/bin`, which must be on
PATH) because macOS ships system Ruby 2.6 and current CocoaPods requires Ruby ≥ 3. `flutter
doctor` shows this as an "out of date" advisory — it is not a blocker; iOS plugins still
build. Do not try to `gem install` a newer CocoaPods on system Ruby; it will fail on
transitive gems (ffi/zeitwerk/i18n) needing Ruby 3. Reaching CocoaPods 1.16+ requires
installing a modern Ruby first. The iOS AdMob app ID and Firebase plist are not yet
configured (see caveats below).

The native pods are now integrated (`pod install` has been run): `ios/Runner.xcworkspace`
references `Pods/Pods.xcodeproj`, and the pubspec's plugins (Firebase, `google_mobile_ads`,
`image_cropper`→TOCropViewController, SDWebImage, etc.) resolve as both CocoaPods and SwiftPM
packages — the SwiftPM version pins live in the two committed `Package.resolved` files. Open
`Runner.xcworkspace` (not `Runner.xcodeproj`) in Xcode. `ios/Podfile` pins **`platform :ios,
'15.0'`** (raised from Flutter's default 13.0) because Firebase 12.x and Google Mobile Ads 13.x
require an iOS 15 deployment target. `ios/Podfile.lock` and `ios/Pods/` are gitignored.

## Known scaffold caveats

- **`file_picker` is intentionally absent** from `pubspec.yaml`: pub resolved it to an
  ancient 3.0.4 (no Android namespace) that breaks the build. Re-add a modern version
  (`^8`+) when implementing file import (FR-001).
- **AdMob uses Google's TEST app ID** in `android/app/src/main/AndroidManifest.xml`
  (`ca-app-pub-3940256099942544~3347511713`). The meta-data is required or the app crashes
  at startup even with no ads shown. Swap for the real ID before release.
- **Firebase is not initialized**: `main.dart` leaves `Firebase.initializeApp` commented
  out and no `google-services.json` / `GoogleService-Info.plist` is present. Wire these up
  before using analytics/crashlytics (requirements §9).

## Architecture

Feature-based clean architecture (requirements §14). Riverpod for state, go_router for routing.

- `lib/main.dart` — wraps the app in `ProviderScope`.
- `lib/app/` — app shell: `app.dart` (`MaterialApp.router`), `router.dart`
  (`routerProvider` exposing a `GoRouter`; only the `/` home route is wired so far),
  `theme.dart` (Material 3 light/dark, `ThemeMode.system`).
- `lib/core/` — cross-cutting concerns (`ads`, `analytics`, `constants`, `services`,
  `storage`, `utils`). `constants/app_tools.dart` defines `kAppTools`, the list driving the
  home grid; each tool declares a `routePath` for its future feature route.
- `lib/features/<feature>/{presentation,domain,data}/` — one folder per feature. Add new
  screens under `presentation`, then register their route in `lib/app/router.dart` and (if
  they appear on the home grid) an `AppTool` entry in `app_tools.dart`.
- `lib/shared/` — reusable `widgets`, `models`, `extensions`. `lib/l10n/` — localization.

When adding a feature: implement it under its `lib/features/<feature>/` layers, wire a
`GoRoute` in `router.dart`, and keep the `AppTool.routePath` in sync.
