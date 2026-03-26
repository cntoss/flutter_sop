# 03 - State Management

## Overview

All projects use **GetX** as the sole state management framework. GetX provides reactive state, dependency injection, and route management in a single package.

---

## Controller Standards

### Base Pattern

Every feature controller must extend `GetxController` and follow this structure:

1. **Reactive state variables** declared at the top
2. **Lifecycle methods** (`onInit`, `onReady`, `onClose`) for setup and teardown
3. **Public methods** for actions triggered by the UI
4. **Private methods** for internal logic

### Reactive Variables

Use the appropriate reactive type for each state:

| Type | Use Case |
|------|----------|
| `RxBool` / `true.obs` | Toggle states (loading, visibility, selection) |
| `RxInt` / `0.obs` | Counters, indices, pagination |
| `RxString` / `''.obs` | Text values, selected IDs |
| `Rx<Model>` / `Model().obs` | Single objects |
| `RxList<T>` / `<T>[].obs` | Lists of data |
| `Rxn<T>` / `Rxn<T>()` | Nullable objects (use when initial value is null) |
| `Rx<TheStates>` | State tracking per API call |

### TheStates Enum

Every API-driven state must use the `TheStates` enum to track its lifecycle:

| State | Meaning |
|-------|---------|
| `initial` | Not yet loaded |
| `loading` | First load in progress |
| `success` | Data loaded successfully |
| `error` | Load failed |
| `loadingMore` | Pagination load in progress |

Each API method in a controller must update its corresponding state variable at each phase.

---

## UI Binding

### Obx Widget

Use `Obx(() => ...)` for reactive UI updates. The widget automatically rebuilds when any `.obs` variable inside it changes.

### GetBuilder

Use `GetBuilder<T>` only when you need manual `update()` calls instead of reactive variables. Prefer `Obx` in most cases.

### Rules for Reactive UI

1. **Never call `.value` inside `Obx` unnecessarily** - access the reactive variable directly when possible
2. **One `Obx` per reactive section** - do not wrap entire screens in a single Obx
3. **Avoid nesting Obx widgets** - flatten the reactive tree
4. **Use `.obs` only for state that drives UI changes** - internal tracking variables do not need to be reactive

---

## Controller Lifecycle

| Method | When to Use |
|--------|-------------|
| `onInit()` | Fetch initial data, set up listeners, initialize values |
| `onReady()` | Post-frame operations (called after the first frame is rendered) |
| `onClose()` | Dispose streams, cancel subscriptions, clean up resources |

### Initialization Order

1. Controller is instantiated via Bindings
2. `onInit()` is called
3. First frame renders
4. `onReady()` is called

Always use `onInit()` for API calls and `onReady()` for post-render actions like scrolling or dialog display.

---

## Controller Scoping

### Feature-Level Controllers

- Registered via `Bindings` and tied to a route
- Automatically disposed when the route is popped
- Preferred for most features

### Global Controllers

- Registered in `AppInitializer` with `permanent: true` or `Get.put()`
- Live for the entire app session
- Used only for: user session, auth state, app settings

### Initializer Pattern

For features that may be accessed from multiple entry points (e.g., chat triggered from notification or from a screen), use an Initializer class:

- Check if the controller is already registered with `Get.isRegistered<T>()`
- Register only if not present
- This prevents duplicate registration errors

---

## State Management Rules

1. **One controller per feature** - do not create multiple controllers for the same feature unless the feature has clearly distinct sub-states (e.g., separate quiz controller and quiz result controller)
2. **No business logic in widgets** - all logic including conditionals, data transformation, and API calls belong in the controller
3. **No `setState()` in StatefulWidgets** - use GetX reactive state instead. StatefulWidgets are only acceptable for animation controllers or platform-specific widget lifecycle (e.g., `TickerProviderStateMixin`)
4. **Keep controllers testable** - accept remote sources via constructor injection, do not instantiate them inside the controller
5. **Do not store BuildContext in controllers** - controllers must remain independent of the widget tree
6. **Clear lists before repopulating on refresh** - when fetching fresh data, clear the existing list before adding new items to prevent duplicates
7. **Use `Get.find<T>()`** to access other controllers, never pass controller references through constructors between features
