# 07 - Routing and Navigation

## Overview

All projects use **GetX routing** for navigation. Mobile apps must use named routes with bindings. CMS apps may use direct widget navigation.

---

## Mobile App Standard: Named Routes with Bindings

### Route Definition

All routes are defined in a single file: `core/routes/app_routes.dart`

Each route is a `GetPage` object with:

- **name**: A static string constant for the route path
- **page**: A builder function returning the screen widget
- **binding**: The Bindings class for dependency injection
- **transition**: Animation transition (default: `Transition.fadeIn`)

### Route Name Constants

Route names are defined as static constants in an `AppRoutes` class:

| Convention | Example |
|-----------|---------|
| Use descriptive path-style names | `/splash`, `/login`, `/home`, `/forgot-password` |
| Feature sub-routes use prefix | `/profile/edit`, `/quiz/result` |

---

## Navigation Methods

| Method | Behavior | When to Use |
|--------|----------|-------------|
| `Get.toNamed(route)` | Push new route onto stack | Standard forward navigation |
| `Get.offNamed(route)` | Replace current route | After completing a flow step |
| `Get.offAllNamed(route)` | Clear stack, go to route | After login/logout |
| `Get.back()` | Pop current route | Back button, cancel |
| `Get.to(() => Widget())` | Push widget directly | Quick navigation without route name |

### Passing Data

| Method | When to Use |
|--------|-------------|
| Route arguments via `Get.toNamed(route, arguments: data)` | Passing data between screens |
| `Get.arguments` in the target screen | Retrieving passed data |
| Controller state | When data is already in a shared controller |

---

## CMS App Navigation

CMS apps may use direct navigation without named routes:

- Use `Get.to(() => ScreenWidget())` for forward navigation
- Use `Get.back()` for back navigation
- Use `Get.offAll(() => ScreenWidget())` for auth redirects

CMS apps typically use a sidebar/menu navigation pattern where the main screen manages page switching via an index or PageController.

---

## Authentication Flow

### Standard Auth Navigation

1. **App Start** → Splash Screen
2. **Splash** checks for stored token:
   - Token exists → Navigate to Home (replace all)
   - No token → Navigate to Login/Onboarding (replace all)
3. **Login success** → Navigate to Home (clear stack)
4. **Logout / Token expired** → Navigate to Login (clear stack)

### Auth Guard

- The auth check happens in the initial controller (`AuthController` or `SplashController`)
- Token validation is done on `onInit()` or `onReady()`
- If the token is invalid (401 from any API), the interceptor triggers logout and redirect

---

## Deep Linking

Mobile apps that support deep linking must:

1. Use the `app_links` package for URI handling
2. Define a `NavigationHelper` that maps URI paths to route names
3. Handle deep links in `AppInitializer` or a dedicated `AppLinkHandler`
4. Support notification-triggered navigation via the same helper

---

## Tab/Bottom Navigation

For apps with a bottom navigation bar or tab-based home screen:

- Use `IndexedStack` to preserve tab state across switches
- Track the current tab index in the `HomeController` as a reactive variable
- Each tab can have its own controller initialized via the Home bindings

---

## Rules

1. **Mobile apps must define all routes in `app_routes.dart`** - no scattered route definitions
2. **Every route must have a Bindings class** in mobile apps (even if empty)
3. **Never use `Navigator.push()` or `Navigator.pop()`** - always use GetX navigation methods
4. **Use `Get.offAllNamed()` for auth transitions** to prevent back-navigation to auth screens
5. **Pass minimal data via route arguments** - prefer loading data in the target controller via API
6. **Route names must be descriptive and consistent** - follow the path-style convention
7. **Transition animations should be consistent** across the app - define a default transition
