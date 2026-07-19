# Picture Helper App Requirements Specification

**Project Name:** Picture Helper (Working Title)
**Version:** 1.0
**Document Type:** Software Requirements Specification (SRS)
**Target Platforms:** Android & iOS
**Framework:** Flutter

---

# 1. Introduction

## 1.1 Purpose

Picture Helper is a cross-platform mobile application that provides users with a collection of image utilities in a single application. The app allows users to compress, edit, convert, organize, share, and export pictures and PDFs directly from their mobile devices.

The application is intended to be simple, fast, and privacy-focused, with most processing performed locally on the device.

---

# 2. Objectives

## Primary Objectives

* Provide an all-in-one picture utility application.
* Support both Android and iOS using a single Flutter codebase.
* Minimize image quality loss during processing.
* Support batch operations.
* Maintain a clean and beginner-friendly user interface.
* Generate revenue through advertisements.
* Provide a scalable architecture for future premium features.

---

# 3. Target Users

### General Users

Users who need quick image editing and conversion tools.

### Students

Users who frequently convert homework or notes into PDFs.

### Office Workers

Users who need to compress images and generate documents.

### Social Media Users

Users who frequently crop, resize, and remove image backgrounds.

---

# 4. Supported Platforms

## Android

### Minimum Version

Android 10 (API Level 29)

### Target Version

Latest stable Android SDK.

### Requirements

* Scoped Storage support
* Material Design 3 support
* ARM64 support

---

## iOS

### Minimum Version

iOS 15

### Requirements

* Human Interface Guidelines compliance
* ARM64 support
* App Tracking Transparency support
* Privacy Manifest support

---

# 5. Functional Requirements

---

# FR-001 Image Selection

## Description

Users shall be able to import images from multiple sources.

## Features

### Gallery Import

* Single image selection
* Multiple image selection

### Camera Import

* Capture and import images directly

### File Import

* Import images using file picker

### Preview

* Preview selected files before processing

---

# FR-002 Image Compression

## Description

Users shall be able to reduce image file sizes while preserving acceptable image quality.

## Features

### Compression Modes

#### Presets

* Low Compression
* Medium Compression
* High Compression

#### Custom Compression

* Quality slider (1–100)

### Information Display

Display:

* Original file size
* Estimated output size
* Compression ratio
* File dimensions

### Batch Processing

Support compressing multiple images simultaneously.

### Supported Formats

* JPG
* JPEG
* PNG
* WEBP

### Requirements

* Original images shall never be overwritten by default.
* Processing should be completed locally whenever possible.

---

# FR-003 Image Editing

## Description

Users shall be able to perform basic image modifications.

## Features

### Transformations

* Rotate left
* Rotate right
* Flip horizontally
* Flip vertically

### Adjustments

* Brightness
* Contrast
* Saturation
* Sharpness

### Filters

* Grayscale
* Vintage
* Sepia
* Black & White

### Editing Controls

* Undo
* Redo
* Reset

---

# FR-004 Image Cropping

## Description

Users shall be able to crop images.

## Features

### Crop Modes

* Free crop
* Fixed aspect ratio crop

### Supported Ratios

* 1:1
* 4:3
* 16:9
* 9:16
* A4

### User Controls

* Zoom
* Pan
* Rotation while cropping

---

# FR-005 File Type Conversion

## Description

Users shall be able to convert images between different formats.

## Supported Formats

### Input

* JPG
* PNG
* WEBP
* BMP
* HEIC

### Output

* JPG
* PNG
* WEBP
* BMP

## Features

* Single conversion
* Batch conversion
* Quality settings
* Preserve metadata where possible

---

# FR-006 Background Removal

## Description

Users shall be able to remove image backgrounds.

## Features

### Automatic Background Removal

The application shall automatically detect foreground subjects and remove backgrounds.

### Output Options

#### Transparent Background

Export as PNG.

#### Replace Background

Users may replace the removed background with:

* Solid colors
* Gradient colors
* Custom images

### Future Enhancements

* Manual eraser
* Edge refinement
* AI object selection

---

# FR-007 PDF Tools

---

## Images to PDF

### Features

* Select multiple images
* Rearrange page order
* Choose page orientation
* Choose page size
* Rename PDF file
* Preview before export

### Page Sizes

* A4
* Letter
* Legal
* Original Size

---

## PDF to Images

### Features

* Export all pages
* Export selected pages
* Choose output image quality

---

# FR-008 File Sharing

## Description

Users shall be able to share generated files.

### Supported Sharing

* Images
* PDFs
* Multiple files simultaneously

### Share Destinations

* Messaging apps
* Email applications
* Cloud storage applications
* Nearby sharing

---

# FR-009 History

## Description

The application shall maintain processing history.

### Features

* View recent files
* Reopen processed files
* Delete individual history entries
* Clear history

### Optional

* Favorite files
* Search history

---

# 6. Non-Functional Requirements

---

## Performance

### App Startup

Less than 3 seconds.

### Processing Performance

Small files (<5 MB):

* Complete within 2 seconds.

Medium files (5–20 MB):

* Complete within 5 seconds.

Large files (>20 MB):

* Complete within 10 seconds whenever possible.

---

## Reliability

* App crash rate below 1%.
* Recovery from interrupted processing.
* Automatic temporary file cleanup.

---

## Security

* User files should remain on-device whenever possible.
* No uploads without explicit user permission.
* Secure temporary file handling.

---

## Usability

* Dark mode support.
* Tablet support.
* Accessible UI.
* Simple navigation with minimal user actions.

---

# 7. Monetization Requirements

---

# Advertising

The application shall support advertisements.

## Ad Provider

### Initial Provider

Google AdMob

### Future Providers

* AppLovin MAX
* Unity Ads
* IronSource

---

## Banner Ads

### Placement

* Home page
* Settings page
* History page

### Requirements

* Responsive sizing
* Non-intrusive

---

## Native Ads

### Placement

* Between tool sections
* Between history items

---

## Interstitial Ads

### Trigger Examples

* After image compression
* After PDF generation
* After background removal

### Rules

* Never interrupt active processing.
* Cooldown period:

```text
At least 60 seconds
```

* Maximum frequency:

```text
1 ad every 2–3 completed actions
```

---

## Rewarded Ads (Optional)

### Rewards

* Temporary ad-free usage
* Unlock premium tools
* Additional AI processing credits

---

# 8. Premium Version (Future)

---

## Premium Benefits

* Remove advertisements
* Unlimited batch processing
* Premium filters
* Advanced background removal
* Faster processing options
* Additional PDF tools

---

## Purchase Models

* Monthly subscription
* Yearly subscription
* Lifetime purchase

---

# 9. Analytics & Crash Reporting

---

## Analytics

Track:

* Daily active users
* Feature usage
* Conversion events
* Ad engagement
* Premium conversion rate

### Provider

Firebase Analytics

---

## Crash Reporting

Track:

* Fatal crashes
* Non-fatal exceptions
* Performance issues

### Provider

Firebase Crashlytics

---

# 10. Privacy Requirements

---

The application shall include:

* Privacy Policy page
* Terms of Service page
* User consent dialogs

---

## GDPR Compliance

Support:

* Consent management
* Data deletion requests

---

## Apple ATT Compliance

Support:

* App Tracking Transparency permission
* Personalized ad consent

---

# 11. Permissions

---

# Android Permissions

```xml
READ_MEDIA_IMAGES
CAMERA
POST_NOTIFICATIONS
INTERNET
ACCESS_NETWORK_STATE
```

Optional:

```xml
READ_EXTERNAL_STORAGE
WRITE_EXTERNAL_STORAGE
```

---

# iOS Permissions

```xml
NSPhotoLibraryUsageDescription
NSPhotoLibraryAddUsageDescription
NSCameraUsageDescription
NSUserTrackingUsageDescription
```

---

# 12. Technical Requirements

---

## Flutter Version

```text
Flutter 3.32+
Dart 3+
```

---

## State Management

```text
Riverpod
```

---

## Architecture

```text
Feature-Based Clean Architecture
```

### Layers

* Presentation
* Domain
* Data
* Core

---

# 13. Suggested Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter

  flutter_riverpod:
  go_router:

  image_picker:
  photo_manager:
  file_picker:

  flutter_image_compress:
  image:
  image_cropper:

  pdf:
  printing:

  share_plus:

  path_provider:
  permission_handler:

  google_mobile_ads:

  firebase_core:
  firebase_analytics:
  firebase_crashlytics:

  in_app_purchase:

  package_info_plus:
  device_info_plus:
```

---

# 14. Suggested Project Structure

```text
lib/
│
├── main.dart
│
├── app/
│   ├── app.dart
│   ├── router.dart
│   └── theme.dart
│
├── core/
│   ├── ads/
│   ├── analytics/
│   ├── constants/
│   ├── services/
│   ├── storage/
│   └── utils/
│
├── features/
│
│   ├── compress/
│   ├── crop/
│   ├── edit/
│   ├── convert/
│   ├── background_remove/
│   ├── pdf/
│   ├── history/
│   ├── settings/
│   └── share/
│
├── shared/
│   ├── widgets/
│   ├── models/
│   └── extensions/
│
└── l10n/
```

---

# 15. Future Features

* OCR text extraction
* Document scanning
* Watermark tools
* AI image enhancement
* EXIF metadata editor
* Password-protected PDFs
* Cloud backup
* Image resizing presets
* Duplicate image finder
* QR code generation

---

# 16. Success Criteria

The project shall be considered successful when:

1. Android and iOS versions are fully functional.
2. All major features support batch processing.
3. Average image processing time remains acceptable.
4. Crash-free sessions exceed 99%.
5. User rating exceeds 4.5 stars.
6. Advertisement integration generates sustainable revenue without harming user experience.
7. Privacy requirements are fully compliant with Google Play and Apple App Store policies.
