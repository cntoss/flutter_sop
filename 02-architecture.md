# 02 - Architecture

## Overview

All projects follow a **Modified Clean Architecture** pattern with GetX as the state management and dependency injection framework. The architecture is layered per feature with clear data flow direction. A **Repository layer** sits between controllers and remote sources to abstract data access.

---

## Architecture Layers

Each feature module is organized into three layers:

### Data Layer

Responsible for raw data retrieval from external sources.

- **Models**: Immutable data classes representing API responses and entities
- **Remote Sources**: Classes that make HTTP calls via the Dio client and return raw parsed responses
- **Local Sources** (when needed): Classes that read/write from local storage or databases

### Repository Layer

Responsible for abstracting data access, combining sources, applying business rules, and returning typed results to the presentation layer.

- **Repositories**: Classes that coordinate between remote sources, local sources, and caching logic
- Repositories are the single point of contact between the presentation layer and the data layer
- Repositories return `Either<AppError, T>` to the controller

### Presentation Layer

Responsible for UI rendering, user interaction, and feature-level state management.

- **Controllers**: GetX controllers that hold reactive state, call repositories, and expose data to views
- **Bindings**: GetX bindings that register repositories, sources, and controllers for a route
- **Screens**: Full-page widgets that compose the UI
- **Widgets**: Feature-specific reusable UI components

---

## Data Flow

```
┌─────────────────────────────────────────────────┐
│                 PRESENTATION                     │
│                                                  │
│  Screen/Widget  ──observes──>  Controller         │
│       │                           │              │
│       │ (user action)             │ (calls)      │
│       └──────────────────>────────┘              │
└───────────────────────────────────┬──────────────┘
                                    │
                                    ▼
┌─────────────────────────────────────────────────┐
│                 REPOSITORY                       │
│                                                  │
│  Repository  ──coordinates──>  Sources            │
│       │                                          │
│       │ (returns Either<AppError, T>)            │
│       │ (applies caching, combines sources)      │
└───────┬─────────────────────────────────────────┘
        │
        ▼
┌─────────────────────────────────────────────────┐
│                    DATA                          │
│                                                  │
│  RemoteSource  ──calls──>  DioApiClient           │
│       │                        │                 │
│       │ (returns parsed model) │ (HTTP)          │
│       └────────────────────────┘                 │
│                                                  │
│  LocalSource  ──reads/writes──>  Storage          │
│                                                  │
│  Model.fromJson()  <──  API Response JSON         │
└─────────────────────────────────────────────────┘
```

**Direction**: Views depend on Controllers. Controllers depend on Repositories. Repositories depend on Sources. Sources depend on the API Client. Dependencies flow inward only.

---

## Per-Feature Structure

### Mobile App (Standard)

```
feature_name/
├── data/
│   ├── model/
│   │   └── feature_model.dart              # Freezed model with fromJson
│   ├── source/
│   │   └── feature_remote_source.dart      # Raw API calls, returns parsed model
│   └── repository/
│       └── feature_repository.dart         # Coordinates sources, returns Either
└── presentation/
    ├── controllers/
    │   ├── feature_controller.dart         # GetxController with reactive state
    │   └── feature_bindings.dart           # Bindings for route-level DI
    ├── screens/
    │   └── feature_screen.dart             # UI screen
    └── widgets/
        └── feature_widget.dart             # Feature-specific widgets
```

### CMS App (Simplified)

```
module_name/
├── controllers/
│   └── module_controller.dart              # Combines state + API calls
├── views/
│   └── module_screen.dart
└── widgets/
    └── module_widget.dart
```

---

## Repository Layer Details

### What the Repository Does

| Responsibility | Example |
|---------------|---------|
| Wraps remote source calls in try-catch | Catches exceptions, returns `Left(AppError)` |
| Combines multiple data sources | Fetches from API, falls back to cache |
| Applies caching strategy | Check local cache first, fetch remote if stale |
| Transforms data for the presentation layer | Maps API response model to a UI-ready model |
| Encapsulates retry logic | Retry failed requests before returning error |

### What the Repository Does NOT Do

- Hold reactive state (that's the controller's job)
- Know about UI or widgets
- Call other repositories (keep repositories independent per feature)
- Make decisions about what to display (that's the controller's job)

### Remote Source vs. Repository Responsibility Split

| Layer | Responsibility |
|-------|---------------|
| **Remote Source** | Makes the HTTP call, parses JSON to model, returns the parsed model or throws |
| **Repository** | Calls remote source inside try-catch, wraps result in `Either`, handles caching, combines sources |

### When a Feature Has Only One Source

Even when a feature only calls a single API with no caching, the repository layer is still required. It provides:

- Consistent interface (`Either<AppError, T>`) for all controllers
- A place to add caching or offline support later without changing the controller
- Clean separation between "how data is fetched" and "how data is managed"

---

## Core Infrastructure Layer

The `core/` directory provides shared infrastructure that all features depend on:

| Component | Responsibility |
|-----------|---------------|
| `network/` | Dio client, interceptors, error types |
| `preferences/` | SharedPreferences and secure storage wrappers |
| `routes/` | Centralized route definitions with bindings |
| `theme/` | Material theme, colors, text styles |
| `config/` | Environment-specific configuration |
| `push_notification/` | Firebase messaging setup |
| `services/` | Platform services (permissions, auth) |
| `extension/` | Dart extensions on BuildContext, String, DateTime |
| `enum/` | Shared enumerations like TheStates |
| `constants/` | Colors, images, endpoints, animation paths |

---

## Key Architecture Rules

1. **Controllers call repositories, never remote sources directly** - the repository is the boundary between presentation and data
2. **Remote sources return parsed models or throw** - they do not return Either (that's the repository's job)
3. **Repositories always return `Either<AppError, T>`** - never throw exceptions to the controller layer
4. **Controllers never import other feature's controllers directly** - use shared state in `GlobalController` or `features/common/` for cross-feature communication
5. **CMS apps may skip the repository layer** and have controllers call the API client directly for simplicity
6. **Models are the single source of truth** for data structure - no ad-hoc Map parsing in controllers or repositories
7. **Screens should be as thin as possible** - delegate all logic to controllers, keep screens declarative
8. **No API calls from screens or widgets** - all API interaction goes through controllers and repositories
9. **The core layer must never import from features** - dependency flows from features to core, not the other way

---

## Global State Management

Every app has a small set of global controllers registered at app startup:

| Controller | Purpose |
|------------|---------|
| `GlobalController` / `UserController` | Current user data, auth state, app-wide settings |
| `HomeController` | Dashboard data, shared feed state |
| `SettingController` | App configuration, feature flags |

Global controllers are registered in `AppInitializer` and accessed via `Get.find<T>()` from any feature.
