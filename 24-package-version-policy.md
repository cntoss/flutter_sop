# 24 - Package Version Policy

## Overview

Managing package dependencies is critical for stability, security, and long-term maintainability. This document defines when and how to add, update, and audit packages.

---

## Adding New Packages

### Evaluation Criteria

Before adding a new dependency, evaluate:

| Criteria | Minimum Threshold |
|----------|------------------|
| Pub.dev score | 100+ pub points |
| Maintenance | Updated within last 12 months |
| Publisher | Verified publisher preferred |
| License | MIT, BSD, or Apache 2.0 |
| Null safety | Must support null safety |
| Platform support | Must support all target platforms (iOS, Android, web if CMS) |

### Decision Process

1. **Do you actually need a package?** - If the functionality is small (< 50 lines), consider writing it yourself
2. **Is there a Flutter/Dart built-in alternative?** - Prefer built-in solutions over third-party
3. **Is the package actively maintained?** - Check issues, PRs, and last commit date
4. **How many transitive dependencies does it add?** - Fewer is better

### Approved Core Packages

These packages are pre-approved for use in any project:

| Package | Purpose | Notes |
|---------|---------|-------|
| `get` | State management, routing, DI | Pin to ^4.6.6 or ^4.7.3 |
| `dio` | HTTP client | Pin to ^5.x |
| `dartz` | Either/functional error handling | Pin to ^0.10.1 |
| `freezed_annotation` | Model annotations | Match with `freezed` version |
| `json_annotation` | JSON annotations | Match with `json_serializable` |
| `shared_preferences` | Local storage | Latest stable |
| `flutter_secure_storage` | Secure storage | Latest stable |
| `cached_network_image` | Image caching | Latest stable |
| `flutter_screenutil` | Responsive scaling | Latest stable |
| `flutter_svg` | SVG rendering | Latest stable |
| `intl` | Formatting | Latest stable |
| `permission_handler` | Permissions | Latest stable |
| `image_picker` | Camera/gallery | Latest stable |
| `firebase_core` | Firebase | Match with other Firebase packages |
| `firebase_messaging` | Push notifications | Match with Firebase core |
| `firebase_crashlytics` | Crash reporting | Match with Firebase core |
| `logger` | Logging | Latest stable |

---

## Version Pinning

### Pinning Strategy

| Package Type | Strategy | Example |
|-------------|----------|---------|
| Core packages (GetX, Dio) | Pin to minor version | `get: ^4.7.3` |
| Firebase packages | Pin all to same release train | All `^3.x` or all `^5.x` |
| UI packages | Pin to major version | `cached_network_image: ^3.0.0` |
| Dev dependencies | Pin to major version | `build_runner: ^2.0.0` |

### pubspec.yaml Rules

- Use caret syntax (`^`) for version constraints
- Never use `any` or leave version unconstrained
- Keep `pubspec.lock` in version control for applications (not for packages/libraries)

---

## Updating Packages

### Regular Updates

Run `flutter pub outdated` monthly to check for available updates.

### Update Priority

| Priority | When to Update |
|----------|---------------|
| **Immediate** | Security vulnerability in a dependency |
| **Soon** | Major version with breaking changes needed for new features |
| **Scheduled** | Minor/patch updates - batch and update monthly |
| **Skip** | Major version upgrade that requires significant refactoring (plan it) |

### Update Process

1. Run `flutter pub outdated` to see what's available
2. Update one package at a time (or related group like all Firebase packages)
3. Run `flutter pub get`
4. Run `flutter analyze` - fix any new warnings
5. Run `flutter test` - fix any broken tests
6. Build and smoke test on both platforms
7. Commit with message: `chore: update {package} from X.Y.Z to A.B.C`

### Flutter SDK Updates

- Pin the Flutter SDK version using `.fvmrc` (FVM) or a documented version
- All team members must use the same Flutter version
- Update the Flutter SDK per project, not per developer machine
- Test thoroughly after Flutter SDK upgrades - they can introduce breaking changes

---

## Dependency Conflicts

When two packages require conflicting versions of a shared dependency:

1. Check if either package has a newer version that resolves the conflict
2. Use `dependency_overrides` in `pubspec.yaml` as a temporary workaround
3. Document the override with a comment explaining why and when to remove it
4. File an issue or PR on the package with the outdated dependency
5. Remove the override as soon as the conflict is resolved upstream

`dependency_overrides` should never be permanent.

---

## Removing Packages

When a package is no longer needed:

1. Remove from `pubspec.yaml`
2. Remove all imports referencing the package
3. Run `flutter pub get`
4. Run `flutter analyze` to catch any missed references
5. Build both platforms to verify

---

## Rules

1. **Evaluate before adding** - every dependency is a long-term commitment
2. **Keep pubspec.lock in version control** - ensures reproducible builds
3. **All team members use the same Flutter version** - use FVM
4. **Update packages monthly** - do not let dependencies go stale
5. **Security updates are immediate** - do not defer known vulnerabilities
6. **Firebase packages must be updated together** - mixing versions causes crashes
7. **Document dependency_overrides** - temporary only, with removal plan
8. **Do not add packages for trivial functionality** - 10 lines of code is better than a dependency
