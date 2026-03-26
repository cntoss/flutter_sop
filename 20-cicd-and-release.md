# 20 - CI/CD and App Release

## Overview

All projects use **Fastlane** for build automation and distribution. Fastlane handles building, signing, and uploading to TestFlight (iOS), Firebase App Distribution (both platforms), and Google Play Store (Android).

---

## Fastlane Setup

### Directory Structure

```
project_root/
├── android/
│   └── fastlane/
│       ├── Fastfile                    # Android lanes
│       ├── Appfile                     # Android app config
│       └── .env.default               # Android environment variables
├── ios/
│   ├── fastlane/
│   │   ├── Fastfile                    # iOS lanes
│   │   ├── Appfile                     # iOS app config
│   │   └── .env.default               # iOS environment variables
│   ├── Gemfile                         # Ruby dependencies
│   └── Gemfile.lock
└── build_app.sh                        # Optional wrapper script
```

### Prerequisites

| Tool | Purpose |
|------|---------|
| Ruby | Fastlane runtime |
| Bundler | Ruby dependency management |
| Fastlane | Build and distribution automation |
| Firebase CLI | Firebase App Distribution uploads |
| Xcode CLI tools | iOS builds |
| Android SDK | Android builds |

---

## Standard Fastlane Lanes

### iOS Lanes

| Lane | Purpose | Distribution Target |
|------|---------|-------------------|
| `beta` | Build staging flavor, upload to TestFlight | TestFlight (internal testers) |
| `release` | Build production flavor, upload to TestFlight | TestFlight (App Store review) |
| `firebase` | Build staging flavor, upload to Firebase | Firebase App Distribution |

### Android Lanes

| Lane | Purpose | Distribution Target |
|------|---------|-------------------|
| `beta` | Build staging flavor APK/AAB, upload to Firebase | Firebase App Distribution |
| `release` | Build production flavor AAB, upload to Play Store | Google Play (internal/production track) |
| `firebase` | Build staging flavor APK, upload to Firebase | Firebase App Distribution |

---

## Distribution Channels

### TestFlight (iOS)

- **Purpose**: Internal testing and App Store submission
- **Staging builds**: Upload to TestFlight for internal testers
- **Production builds**: Upload to TestFlight, then submit for App Store review
- **Requirements**: Valid Apple Developer account, App Store Connect API key or credentials
- **Automatic versioning**: Fastlane `increment_build_number` before upload

### Firebase App Distribution

- **Purpose**: Quick distribution to testers (both Android and iOS)
- **When to use**: Sprint reviews, QA testing, client demos
- **Requirements**: Firebase project, `firebase_app_distribution` Fastlane plugin
- **Tester groups**: Define groups in Firebase console (e.g., "internal", "client", "qa")
- **Release notes**: Pass changelog or last 3 commit messages as release notes

### Google Play Store

- **Purpose**: Production Android release
- **Track options**: internal → alpha → beta → production
- **Requirements**: Google Play service account JSON key
- **Upload format**: Always use AAB (App Bundle), never APK
- **Automatic versioning**: Read from `version.txt` or `pubspec.yaml`

---

## Version Management

### Version Format

`MAJOR.MINOR.PATCH+BUILD_NUMBER`

Example: `2.1.3+145`

| Part | When to Increment |
|------|------------------|
| MAJOR | Breaking changes, major redesign |
| MINOR | New features |
| PATCH | Bug fixes, small improvements |
| BUILD_NUMBER | Every build (auto-incremented by Fastlane) |

### Version Source of Truth

- Version is defined in `pubspec.yaml` (`version: X.Y.Z+N`)
- Optionally maintained in a `version.txt` file for CI scripts
- Fastlane reads and increments the build number before each upload

### Version Incrementing Rules

- **Build number**: Auto-increment on every CI build
- **Patch version**: Increment manually when releasing bug fixes
- **Minor version**: Increment when releasing new features
- **Major version**: Increment on significant redesigns (rare)

---

## Build Script (Optional)

A `build_app.sh` wrapper script can simplify builds:

| Command | Action |
|---------|--------|
| `./build_app.sh ios beta` | Build iOS staging, upload to TestFlight |
| `./build_app.sh ios firebase` | Build iOS staging, upload to Firebase |
| `./build_app.sh android beta` | Build Android staging, upload to Firebase |
| `./build_app.sh android release` | Build Android production, upload to Play Store |

The script should:

1. Run `flutter clean`
2. Run `flutter pub get`
3. Run `build_runner` if using Freezed models
4. Call the appropriate Fastlane lane

---

## Code Signing

### iOS

| Item | Storage |
|------|---------|
| Certificates | Apple Developer Portal / Fastlane Match |
| Provisioning profiles | Apple Developer Portal / Fastlane Match |
| App Store Connect API key | Secure CI/CD secrets |

Use **Fastlane Match** for team certificate management - it stores certificates in a private Git repo and distributes them to the team.

### Android

| Item | Storage |
|------|---------|
| Upload keystore (`.jks` or `.keystore`) | Secure storage, backed up |
| Keystore password | CI/CD secrets, not in version control |
| Key alias and password | CI/CD secrets, not in version control |
| Google Play service account JSON | CI/CD secrets |

The keystore file may be kept in the repository (it's encrypted) but passwords must never be committed.

---

## Release Checklist

### Before Every Release

- [ ] All features for the release are merged to the release branch
- [ ] Version number updated in `pubspec.yaml`
- [ ] Build succeeds for both platforms
- [ ] Staging build tested by QA / client
- [ ] Release notes prepared
- [ ] No critical bugs open for the release

### iOS Release

- [ ] Build production flavor
- [ ] Upload to TestFlight via Fastlane
- [ ] Test on TestFlight
- [ ] Submit for App Store review
- [ ] Monitor review status
- [ ] Release to App Store after approval

### Android Release

- [ ] Build production flavor AAB
- [ ] Upload to Google Play internal track via Fastlane
- [ ] Test on internal track
- [ ] Promote to production track
- [ ] Monitor rollout

---

## Hotfix Process

1. Create a `hotfix/` branch from the production tag
2. Apply the fix
3. Increment the PATCH version
4. Build and test on staging
5. Build production and upload via Fastlane
6. Merge hotfix back to `develop` and `main`

---

## Rules

1. **Never upload builds manually** - always use Fastlane
2. **Never commit signing credentials** (passwords, API keys) to version control
3. **Always use AAB for Play Store** - APK is only for Firebase distribution
4. **Increment build number on every upload** - duplicate build numbers are rejected
5. **Test staging build before production** - never go straight to production
6. **Back up the Android keystore** - losing it means you cannot update the app
7. **Release notes must accompany every distribution** - even internal builds
8. **Keep Fastlane and its plugins updated** - outdated Fastlane causes signing failures
