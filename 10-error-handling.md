# 10 - Error Handling

## Overview

Error handling follows a layered approach. Network errors are caught at the API layer, wrapped in typed error classes, and surfaced to the user through controllers. Mobile apps use the `Either` pattern from the `dartz` package. CMS apps may use simpler try-catch patterns.

---

## Error Hierarchy

### Standard Error Classes

| Class | Purpose |
|-------|---------|
| `AppError` | Abstract base class for all application errors |
| `ApiErrorResponse` | Server returned an error with a status code and message |
| `InternalAppError` | Unexpected error within the app (parsing failure, null reference) |
| `ApiConnectionRefusedError` | Network unreachable, socket exception |
| `ApiNotRespondingException` | Request timed out |

### AppError Fields

| Field | Type | Purpose |
|-------|------|---------|
| `message` | `String` | Human-readable error description |
| `statusCode` | `int?` | HTTP status code (for API errors) |

---

## Either Pattern (Mobile Apps)

### How It Works

Remote source methods return `Either<AppError, T>` where:

- **Left (AppError)**: The operation failed - contains the error details
- **Right (T)**: The operation succeeded - contains the result data

### Controller Handling

Controllers use `.fold()` to handle both cases:

- Left handler: update state to error, optionally show a snackbar or dialog
- Right handler: update reactive variables with the result, update state to success

### Benefits

- Forces explicit error handling at every call site
- No uncaught exceptions bubbling up to the UI
- Type-safe error propagation without try-catch chains

---

## CMS App Error Handling

CMS apps use a simpler approach:

1. API calls are wrapped in try-catch within the controller
2. On success: parse the response and update state
3. On error: show an error dialog via `DialogHelper`
4. On 401/403: clear session and redirect to login

---

## User-Facing Error Feedback

### Standard Feedback Methods

| Method | When to Use |
|--------|-------------|
| Snackbar (bottom toast) | Non-critical errors, validation messages, success confirmations |
| Error Dialog | Critical errors that block the current flow |
| Loading Dialog | During API calls (shown before, hidden after) |
| Empty State Widget | When a list has no data (not an error, but an empty result) |
| Inline Error | Form validation errors shown below the field |

### DialogHelper

Every project must have a `DialogHelper` utility class providing:

| Method | Purpose |
|--------|---------|
| `showLoading()` | Display a loading overlay |
| `hideLoading()` | Dismiss the loading overlay |
| `showErrorDialog(title, description)` | Show an error dialog with a message |
| `showConfirmationDialog()` | Show a confirmation dialog with yes/no actions |

### Snackbar / Toast

Use `showSnackBar()` or GetX's `Get.snackbar()` for lightweight messages. Keep messages short and actionable.

---

## Network Error Mapping

| Scenario | Error Type | User Message |
|----------|-----------|--------------|
| No internet | `SocketException` | "No internet connection. Please check your network." |
| Timeout | `TimeoutException` | "Server is not responding. Please try again." |
| Server error (500) | `ApiErrorResponse` | "Something went wrong. Please try again later." |
| Validation error (400/422) | `ApiErrorResponse` | Show the server's validation message |
| Unauthorized (401) | Interceptor handles | Auto-redirect to login |
| Forbidden (403) | Interceptor handles | Auto-redirect to login |

---

## Rules

1. **Never show raw error messages or stack traces to users** - always map to user-friendly messages
2. **Every API call must have error handling** - no unhandled futures
3. **Loading indicators must always be dismissed** - use try-finally or ensure `hideLoading()` is called in both success and error paths
4. **401/403 errors are handled by the interceptor, not individual controllers** - controllers do not need to check for auth errors
5. **Use `TheStates.error` to track error state** - the UI can show appropriate feedback based on this state
6. **Log errors for debugging** - use the Logger utility to log error details in debug builds
7. **Never swallow errors silently** - at minimum, log them even if the user does not see a message
8. **Internet connectivity should be checked** before making API calls when appropriate (use `InternetConnectionChecker` or similar)
