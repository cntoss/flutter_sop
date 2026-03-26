# 19 - Performance Guidelines

## Overview

Performance issues directly impact user experience and app store ratings. These guidelines cover common performance pitfalls and optimization practices that should be followed during development.

---

## Widget Build Optimization

### Const Constructors

Use `const` wherever possible:

- All StatelessWidgets without runtime parameters should have `const` constructors
- Static child widgets within a build method should be `const`
- This prevents unnecessary widget rebuilds

### Rebuild Minimization with GetX

| Practice | Impact |
|----------|--------|
| Wrap only the reactive section in `Obx` | Prevents rebuilding the entire screen |
| Avoid wrapping the full screen in a single `Obx` | Each Obx should cover the smallest possible widget tree |
| Use `GetBuilder` with `id` parameter for granular updates | Limits rebuild to specific sections |
| Never trigger state changes inside `build()` | Causes infinite rebuild loops |

### Widget Extraction

- Extract large widget trees into separate widget classes (not just methods)
- Widget classes get their own `Element` in the tree and can skip rebuilds
- Methods rebuild every time the parent rebuilds

---

## Image Optimization

### Network Images

| Practice | Tool |
|----------|------|
| Always cache network images | `cached_network_image` package |
| Provide placeholder and error widgets | Prevents layout jumps |
| Use thumbnail URLs for lists, full URLs for detail views | Reduces bandwidth |
| Specify image dimensions when known | Prevents layout recalculation |

### Asset Images

- Provide images at 1x, 2x, and 3x resolutions
- Use SVG for icons and simple graphics (scales without quality loss)
- Use WebP format where possible for smaller file sizes
- Compress PNG/JPG assets before adding to the project

### Image Upload

- Compress images before uploading (reduce resolution and quality)
- Set maximum upload dimensions (e.g., 1080px width for profile photos)
- Show upload progress to the user

---

## List Performance

### Large Lists

| Practice | When |
|----------|------|
| Use `ListView.builder` | Always for dynamic lists |
| Never use `ListView` with `children: [...]` for large lists | It builds all children at once |
| Use `ListView.separated` for lists with dividers | Cleaner than manual dividers |
| Set `itemExtent` when all items have the same height | Skips layout calculation |

### Pagination

- Implement pagination for any list that can exceed 20 items
- Use `TheStates.loadingMore` for pagination loading state
- Load the next page when the user scrolls to ~80% of the current list
- Show a loading indicator at the bottom while fetching more

### Infinite Scroll

Use `infinite_scroll_pagination` package or manual scroll listener for paginated lists. Never fetch all data at once for large datasets.

---

## Memory Management

### Controller Disposal

- Feature controllers tied to routes auto-dispose via Bindings
- Global controllers persist for the app lifetime (this is intentional)
- Cancel streams, timers, and animation controllers in `onClose()`
- Dispose `TextEditingController`, `ScrollController`, `PageController` in `onClose()`

### Image Memory

- Use `CachedNetworkImage` which manages memory cache automatically
- For apps displaying many images (galleries, feeds), limit cache size
- Clear image cache on low memory warnings if needed

### Video Memory

- Dispose video controllers when not visible
- Pause videos when scrolled off screen
- Do not preload multiple videos simultaneously

---

## App Startup Performance

### Initialization Order

Optimize the startup sequence:

1. **Essential first**: Firebase, secure storage, shared preferences
2. **Visible next**: Theme, initial route, splash screen
3. **Deferred**: Notification setup, analytics, non-critical services

### Splash Screen

- Use a native splash screen (`flutter_native_splash`) for instant display
- Perform initialization work while the splash is showing
- Do not add artificial delays to splash screens

---

## Network Performance

| Practice | Benefit |
|----------|---------|
| Set connect and receive timeouts | Prevents hanging requests |
| Cancel requests when navigating away | Prevents wasted bandwidth |
| Use `CancelToken` for search-as-you-type | Only the latest request matters |
| Debounce search input (300-500ms) | Reduces API call volume |
| Cache GET responses locally when data is stable | Reduces repeat calls |

---

## Build Size Optimization

### Android

| Practice | Command/Setting |
|----------|----------------|
| Use app bundles instead of APK | `flutter build appbundle` |
| Enable R8 shrinking | `minifyEnabled true` in build.gradle |
| Enable resource shrinking | `shrinkResources true` in build.gradle |
| Split per ABI | `--split-per-abi` for APK builds |

### iOS

| Practice | Setting |
|----------|---------|
| Enable bitcode | Xcode build settings |
| Strip debug symbols for release | Xcode build settings |
| Use `--tree-shake-icons` | Removes unused Material icons |

### General

- Remove unused dependencies from `pubspec.yaml`
- Use `--tree-shake-icons` flag in release builds
- Review asset sizes - compress large images and remove unused assets
- Use deferred/lazy loading for features not needed at startup

---

## Rules

1. **Use `const` constructors aggressively** - it's the easiest performance win
2. **Always use `ListView.builder`** for dynamic lists - never `Column` + `map()`
3. **Always cache network images** - never load raw network images
4. **Compress before upload** - images and videos must be compressed client-side
5. **Paginate all lists** that can grow beyond 20 items
6. **Dispose controllers and streams** in `onClose()`
7. **Debounce search inputs** - no API call on every keystroke
8. **Use app bundles for Android** - never submit APK to Play Store
