# 16 - New Project Checklist

## Overview

This checklist covers every step required to bootstrap a new Flutter project following company standards. Complete each section in order.

---

## Phase 1: Project Setup

- [ ] Create Flutter project with `flutter create --org com.companyname project_name`
- [ ] Set minimum SDK versions (Android: minSdkVersion 24, iOS: 14.0)
- [ ] Configure `analysis_options.yaml` with recommended lints
- [ ] Set up Git repository with `.gitignore` (include generated files policy)
- [ ] Create branch structure: `main`, `develop`, `staging`
- [ ] Set up Git hooks (commitlint, pre-commit formatting) if applicable

---

## Phase 2: Flavor and Environment Configuration

- [ ] Define flavors in `flavors.dart` (minimum: staging, production)
- [ ] Create `AppConfiguration` class with base URLs per environment
- [ ] Create entry point classes per flavor
- [ ] Configure Android `productFlavors` in `build.gradle`
- [ ] Configure iOS schemes per flavor in Xcode
- [ ] Set up `.env` files per environment in `assets/env/` (if using flutter_dotenv)
- [ ] Add environment files to `.gitignore`
- [ ] Verify each flavor builds and runs independently

---

## Phase 3: Core Infrastructure

### Network Layer
- [ ] Add Dio dependency
- [ ] Create `DioApiClient` with standard configuration
- [ ] Create `AuthInterceptor` for bearer token
- [ ] Create `TokenRefreshInterceptor` (if using refresh tokens)
- [ ] Add `PrettyDioLogger` for debug builds
- [ ] Create `AppError` hierarchy (AppError, ApiErrorResponse, InternalAppError)
- [ ] Define API endpoints file

### Storage Layer
- [ ] Add SharedPreferences and FlutterSecureStorage dependencies
- [ ] Create `AppSharedPref` wrapper class
- [ ] Create `Preferences` secure storage wrapper
- [ ] Define storage key constants

### Theme Layer
- [ ] Define `AppColors` with project color palette
- [ ] Register custom fonts in `pubspec.yaml`
- [ ] Create `AppTextStyles` with standard text styles
- [ ] Configure `ThemeData` in the main app widget
- [ ] Set up `flutter_screenutil` (mobile) or `Responsive` widget (web)

### Utilities
- [ ] Create `DialogHelper` with loading, error, and confirmation dialogs
- [ ] Create `Logger` utility
- [ ] Create `AppValidators` with standard form validators
- [ ] Create standard extensions (BuildContext, DateTime, String, num)
- [ ] Create `TheStates` enum

---

## Phase 4: App Initialization

- [ ] Create `AppInitializer` class
- [ ] Register core dependencies in order (storage → network → services)
- [ ] Configure system UI (orientation lock, status bar style)
- [ ] Initialize Firebase (if applicable)
- [ ] Set up `GetMaterialApp` with theme and initial route

---

## Phase 5: Authentication Feature

- [ ] Create login feature module (data/model, data/source, data/repository, presentation)
- [ ] Create signup feature module (if applicable)
- [ ] Create forgot password feature module (if applicable)
- [ ] Create splash screen with auth check
- [ ] Implement token storage on login success
- [ ] Implement logout with session clearing
- [ ] Set up 401 handling in interceptor
- [ ] Define auth routes in `app_routes.dart`

---

## Phase 6: Home and Navigation

- [ ] Create home/main feature module
- [ ] Set up bottom navigation or sidebar menu
- [ ] Create `GlobalController` for app-wide state
- [ ] Define main routes in `app_routes.dart`
- [ ] Implement tab state preservation with `IndexedStack`

---

## Phase 7: Firebase Services (If Applicable)

- [ ] Set up Firebase project per flavor
- [ ] Add Firebase dependencies
- [ ] Generate `firebase_options.dart` per flavor
- [ ] Implement `FirebaseNotificationService`
- [ ] Create Android notification channel
- [ ] Handle notification taps with navigation
- [ ] Set up Crashlytics (production/staging only)
- [ ] Configure Firestore rules (if using real-time features)

---

## Phase 8: Common Components

- [ ] Create `CommonButton` widget
- [ ] Create `CustomTextField` widget
- [ ] Create `CustomAppBar` widget
- [ ] Create `CachedImageView` widget
- [ ] Create `NoRecordFound` empty state widget
- [ ] Create permission service for camera, gallery, notifications

---

## Phase 9: Mason Bricks

- [ ] Initialize Mason (`mason init`)
- [ ] Create or copy `feature` brick from company template
- [ ] Create or copy `model` brick from company template
- [ ] Verify `mason make feature` generates correct structure (with repository layer)
- [ ] Add `mason.yaml` and `bricks/` to version control

---

## Phase 10: Fastlane CI/CD

- [ ] Install Fastlane and create `Gemfile`
- [ ] Set up iOS Fastlane (`ios/fastlane/Fastfile`, `Appfile`)
- [ ] Set up Android Fastlane (`android/fastlane/Fastfile`, `Appfile`)
- [ ] Configure iOS code signing (Match or manual)
- [ ] Configure Android keystore and signing config
- [ ] Create `beta` lane for TestFlight upload (iOS)
- [ ] Create `firebase` lane for Firebase App Distribution (both platforms)
- [ ] Create `release` lane for Play Store upload (Android)
- [ ] Test each lane with a staging build
- [ ] Create `build_app.sh` wrapper script (optional)

---

## Phase 11: Build Verification

- [ ] Verify staging flavor builds on Android
- [ ] Verify staging flavor builds on iOS
- [ ] Verify production flavor builds on Android
- [ ] Verify production flavor builds on iOS
- [ ] Verify Firebase works per flavor
- [ ] Verify API calls work per environment
- [ ] Verify push notifications on both platforms
- [ ] Run `flutter analyze` with zero issues

---

## Phase 12: Documentation

- [ ] Create `CLAUDE.md` with project-specific context for AI assistance
- [ ] Document environment setup in project README
- [ ] Document build commands per flavor
- [ ] Document API base URLs and credentials location

---

## Dependencies Checklist

### Required for Every Project

| Package | Purpose |
|---------|---------|
| `get` | State management, routing, DI |
| `dio` | HTTP client |
| `shared_preferences` | Local key-value storage |
| `flutter_secure_storage` | Secure token storage |
| `dartz` | Either pattern for error handling (mobile apps) |
| `flutter_screenutil` | Responsive scaling (mobile apps) |
| `cached_network_image` | Image caching |
| `flutter_svg` | SVG rendering |
| `intl` | Date/number formatting |
| `permission_handler` | Runtime permissions |
| `image_picker` | Camera and gallery |

### Required for Firebase Projects

| Package | Purpose |
|---------|---------|
| `firebase_core` | Firebase initialization |
| `firebase_messaging` | Push notifications |
| `flutter_local_notifications` | Local notification display |
| `firebase_crashlytics` | Crash reporting |
| `cloud_firestore` | Real-time database (if chat) |

### Required for Mobile Apps with Freezed Models

| Package | Purpose |
|---------|---------|
| `freezed_annotation` | Model annotations |
| `json_annotation` | JSON annotations |
| `freezed` | Code generator (dev dependency) |
| `json_serializable` | JSON code generator (dev dependency) |
| `build_runner` | Code generation runner (dev dependency) |

### Optional Based on Features

| Package | Purpose |
|---------|---------|
| `google_maps_flutter` | Maps |
| `geolocator` | Location services |
| `video_player` + `chewie` | Video playback |
| `fl_chart` | Charts and graphs |
| `lottie` | Animations |
| `in_app_purchase` | Subscriptions |
| `flutter_html` | HTML rendering |
| `quill_html_editor` | Rich text editing |
| `logger` | Logging |
| `flutter_dotenv` | Environment variables |
| `flutter_flavorizr` | Flavor generation |
| `flutter_gen` | Asset code generation |
