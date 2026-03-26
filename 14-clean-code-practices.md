# 14 - Clean Code Practices

## Overview

Clean code practices ensure consistency, readability, and maintainability across all projects and team members. These standards apply to every Dart file in every project.

---

## Naming Conventions

### Classes

| Type | Convention | Example |
|------|-----------|---------|
| Controllers | PascalCase + `Controller` suffix | `HomeController`, `LoginController` |
| Models | PascalCase + `Model`/`Response`/`Data` suffix | `UserModel`, `LoginResponse`, `PlayerData` |
| Remote Sources | PascalCase + `RemoteSource` suffix | `HomeRemoteSource`, `ChatRemoteSource` |
| Bindings | PascalCase + `Bindings` suffix | `LoginBindings`, `HomeBindings` |
| Screens | PascalCase + `Screen` suffix | `SplashScreen`, `ProfileScreen` |
| Widgets | PascalCase descriptive name | `NetWealthWidget`, `CommonButton` |
| Services | PascalCase + `Service` suffix | `NotificationService`, `PermissionService` |
| Helpers | PascalCase + `Helper` suffix | `DialogHelper`, `NavigationHelper` |
| Enums | PascalCase (singular) | `TheStates`, `Flavor`, `AppEnvironment` |

### Variables and Methods

| Type | Convention | Example |
|------|-----------|---------|
| Local variables | camelCase | `userName`, `isLoading`, `playerList` |
| Private variables | camelCase with `_` prefix | `_client`, `_timer` |
| Observable variables | camelCase with `.obs` | `isLoading.obs`, `userData.obs` |
| Methods | camelCase, verb-first | `fetchUsers()`, `updateProfile()`, `deleteAccount()` |
| Boolean variables | camelCase, `is`/`has`/`can` prefix | `isLoggedIn`, `hasSubscription`, `canEdit` |
| Constants | camelCase or SCREAMING_SNAKE_CASE | `primaryColor`, `AUTH_TOKEN_KEY` |

### Files

| Type | Convention | Example |
|------|-----------|---------|
| All Dart files | snake_case | `home_controller.dart`, `user_model.dart` |
| Test files | snake_case + `_test` suffix | `home_controller_test.dart` |

---

## Code Organization Within a File

### Standard Order in a Controller File

1. Constructor and injected dependencies
2. Reactive state variables (grouped by purpose)
3. Lifecycle methods (`onInit`, `onReady`, `onClose`)
4. Public methods (API calls, user actions)
5. Private helper methods

### Standard Order in a Screen File

1. Controller reference (`Get.find<T>()`)
2. `build()` method
3. Private widget builder methods (extracted sections of the UI)

### Standard Order in a Model File

1. Factory/constructor
2. Fields
3. `fromJson` factory
4. `toJson` method

---

## Widget Composition

### Extract, Don't Nest

When a screen's `build()` method exceeds ~80 lines, extract sections into private methods or separate widget classes.

### Decision Guide: Method vs. Widget Class

| Criteria | Private Method | Separate Widget Class |
|----------|---------------|----------------------|
| Used in one screen only | Yes | No |
| Needs its own state | No | Yes |
| Reused across screens | No | Yes |
| Complex with many parameters | No | Yes |

### Const Constructors

Use `const` constructors on all StatelessWidgets and StatefulWidgets where possible. This enables Flutter's widget tree optimization.

---

## GetX-Specific Clean Code

### Controller Method Structure

Every API-calling method in a controller should follow this pattern:

1. Set state to `TheStates.loading`
2. Call remote source
3. Handle result (Either fold or try-catch)
4. On success: update data, set state to `TheStates.success`
5. On error: set state to `TheStates.error`, show feedback

### Avoid GetX Anti-Patterns

| Anti-Pattern | Correct Approach |
|-------------|-----------------|
| God controller with 50+ methods | Split into focused controllers per feature |
| Calling `Get.put()` in build methods | Use Bindings or Initializer pattern |
| Using `Get.context` | Pass necessary data through controller state |
| Mixing `Obx` and `GetBuilder` in the same feature | Pick one approach per feature (prefer `Obx`) |
| Chaining `Get.to()` calls | Navigate once, handle flow in the target controller |
| Using `ever()`, `once()` excessively | Prefer direct method calls over reactive workers for simple cases |

---

## API Call Patterns

### Naming Convention for API Methods

| Prefix | Purpose | Example |
|--------|---------|---------|
| `get` | Fetch data | `getUsers()`, `getProfile()` |
| `create` | Create a new resource | `createAccount()`, `createGoal()` |
| `update` | Modify an existing resource | `updateProfile()`, `updatePassword()` |
| `delete` | Remove a resource | `deleteAccount()`, `deleteGoal()` |
| `submit` | Submit a form or action | `submitQuiz()`, `submitFeedback()` |
| `upload` | Upload a file | `uploadImage()`, `uploadVideo()` |

### Pagination

For paginated lists:

- Track `currentPage` and `totalPages` / `hasMore` in the controller
- Use `TheStates.loadingMore` for subsequent page loads
- Append new items to the existing list (do not replace)
- Clear the list only on refresh (pull-to-refresh)

---

## Import Organization

Imports within a Dart file should be ordered:

1. `dart:` imports (core Dart libraries)
2. `package:` imports (third-party packages)
3. Relative project imports

Within each group, sort alphabetically. Use barrel files to reduce import clutter.

---

## Code Review Checklist

Before submitting code for review, verify:

- [ ] No hardcoded strings (colors, URLs, keys) - all defined in constants
- [ ] No business logic in widgets - all logic in controllers
- [ ] No direct API calls outside remote sources
- [ ] Controllers use constructor injection for dependencies
- [ ] Reactive variables are properly typed (not `dynamic`)
- [ ] Error states are handled and shown to the user
- [ ] Loading indicators are shown during API calls
- [ ] `TheStates` enum is used for all API-driven state
- [ ] File names follow snake_case convention
- [ ] Class names follow PascalCase convention
- [ ] No unused imports or variables
- [ ] `const` constructors used where applicable
- [ ] No `print()` statements - use Logger
- [ ] No commented-out code blocks left in the file

---

## Analysis Options

Every project must have `analysis_options.yaml` configured with appropriate lints. At minimum:

- Enable recommended Flutter lints (`flutter_lints` package)
- Allow `avoid_print` only in utility logger classes
- Treat warnings as errors in CI/CD

---

## Git Practices

### Commit Messages

Use conventional commit format:

| Prefix | Purpose |
|--------|---------|
| `feat:` | New feature |
| `fix:` | Bug fix |
| `refactor:` | Code refactoring without behavior change |
| `style:` | Formatting, spacing, semicolons |
| `docs:` | Documentation changes |
| `chore:` | Build, CI, tooling changes |
| `test:` | Adding or updating tests |

### Branch Naming

| Pattern | Example |
|---------|---------|
| `feature/{ticket-id}-{short-description}` | `feature/APP-123-user-profile` |
| `fix/{ticket-id}-{short-description}` | `fix/APP-456-login-crash` |
| `hotfix/{short-description}` | `hotfix/payment-timeout` |

### Pull Requests

- One feature per PR
- PR description must explain what changed and why
- Self-review before requesting team review
- Resolve all lint warnings before creating PR
