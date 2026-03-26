# 04 - Dependency Injection

## Overview

Dependency injection is handled entirely through GetX's built-in service locator. There are two levels of DI: app-level (global) and feature-level (route-bound).

---

## App-Level DI (AppInitializer)

The `AppInitializer` class is responsible for registering all core dependencies at app startup. This runs once before the app renders.

### Registration Order

Dependencies must be registered in order of their dependency chain:

1. **Storage**: SharedPreferences, FlutterSecureStorage
2. **Preferences**: AppSharedPref, Preferences (wrapping storage)
3. **Network**: Dio instance, EnvironmentHelper
4. **API Client**: DioApiClient (depends on Dio, Preferences, EnvironmentHelper)
5. **Services**: NotificationService, PermissionService
6. **Global Controllers**: GlobalController / CurrentUserController

### Registration Methods

| Method | Behavior | When to Use |
|--------|----------|-------------|
| `Get.put(instance)` | Creates immediately, singleton | Global controllers, core services |
| `Get.put(instance, permanent: true)` | Persists even when no listeners | Storage, API client, preferences |
| `Get.lazyPut(() => instance)` | Created on first `Get.find()` | Feature controllers in bindings |

---

## Feature-Level DI (Bindings)

Every feature with a route must have a Bindings class that registers its dependencies.

### Bindings Structure

Each Bindings class registers dependencies in this order:

1. Registers the feature's Remote Source with `Get.lazyPut()` (depends on DioApiClient from global)
2. Registers the feature's Repository with `Get.lazyPut()` (depends on Remote Source)
3. Registers the feature's Controller with `Get.put()` (depends on Repository)

### Registration Chain in Bindings

The dependency chain flows: **API Client (global) → Remote Source → Repository → Controller**

- Remote Source is registered first, receives `Get.find<DioApiClient>()`
- Repository is registered second, receives `Get.find<RemoteSource>()`
- Controller is registered last, receives `Get.find<Repository>()`
- The API client is resolved from the global registration

---

## Accessing Dependencies

| Scenario | Method |
|----------|--------|
| Access a registered dependency | `Get.find<T>()` |
| Check if registered | `Get.isRegistered<T>()` |
| Access in a screen/widget | `final controller = Get.find<FeatureController>()` |
| Access global controller from a feature | `Get.find<GlobalController>()` |

---

## Initializer Pattern (For Non-Route Features)

Some features are triggered outside of route navigation (e.g., chat from a push notification, or a shared component). For these, use an Initializer class:

1. Check `Get.isRegistered<T>()` before registering
2. Use `Get.lazyPut()` for the remote source
3. Use `Get.put()` for the controller
4. Call the initializer from wherever the feature is needed

This prevents duplicate registration and supports multiple entry points.

---

## Rules

1. **Never instantiate controllers with `new` or direct constructors in widgets** - always go through GetX registration
2. **Remote sources must be injected via constructor** into controllers, not created inside the controller
3. **Global dependencies use `permanent: true`** to prevent premature disposal
4. **Feature dependencies are tied to routes** via Bindings and auto-dispose when the route is removed
5. **CMS apps may register all controllers globally** in `main.dart` since CMS apps typically have a single navigation context
6. **Mobile apps must use Bindings per route** for memory efficiency - do not register all controllers globally
7. **Do not use `Get.create()`** unless you specifically need a new instance per access (rare)
8. **Async initialization** (e.g., SharedPreferences) must complete before DI registration - use `await` in `AppInitializer`
