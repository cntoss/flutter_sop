# 21 - Logging and Analytics

## Overview

Logging and analytics provide visibility into app behavior, user patterns, and errors. Logging is for developers (debugging and monitoring). Analytics is for product decisions (usage tracking).

---

## Logging

### Logger Package

All projects use the `logger` package for structured logging.

### Log Levels

| Level | Method | When to Use |
|-------|--------|-------------|
| Debug | `logger.d()` | Development-time debugging (API payloads, state changes) |
| Info | `logger.i()` | Significant events (login success, screen navigation) |
| Warning | `logger.w()` | Recoverable issues (fallback used, deprecated API called) |
| Error | `logger.e()` | Caught exceptions, failed operations |

### Logger Configuration

- Pretty printing enabled in debug builds
- Logger output disabled in release builds
- Method count set to 0 for clean output (increase when debugging stack traces)

### What to Log

| Category | Examples |
|----------|---------|
| API calls | Endpoint, status code, error message (not full body) |
| Auth events | Login, logout, token refresh, session expiry |
| Navigation | Screen transitions (debug only) |
| State changes | Important state transitions (not every observable update) |
| Errors | All caught exceptions with context |

### What NOT to Log

- Tokens, passwords, or sensitive user data
- Full request/response bodies in staging or production
- Every widget rebuild or minor UI event
- Verbose data that floods the console

---

## Crash Reporting

### Firebase Crashlytics

Crashlytics is the standard crash reporting tool.

### Setup

1. Initialize Crashlytics in `main()` after Firebase
2. Set `FlutterError.onError` to report Flutter framework errors
3. Set `PlatformDispatcher.instance.onError` for async errors
4. Set user identifier after login for crash attribution

### Non-Fatal Error Reporting

Use `FirebaseCrashlytics.instance.recordError()` for:

- API errors that are caught but worth tracking
- Parsing failures that indicate API contract changes
- Feature-specific errors that might indicate a pattern

### Custom Keys

Set custom keys on Crashlytics for debugging context:

| Key | Value |
|-----|-------|
| `user_id` | Current user ID |
| `flavor` | Current build flavor |
| `last_screen` | Last visited screen name |

---

## Analytics (When Required)

Analytics tracking is implemented only when the client requires it or when the project includes a dashboard for usage metrics.

### Common Analytics Tools

| Tool | When to Use |
|------|-------------|
| Firebase Analytics | Default choice for basic event tracking |
| Mixpanel | When detailed funnel/retention analysis is needed |
| Custom backend | When analytics feed into the CMS dashboard |

### Standard Events to Track (If Analytics Required)

| Event | When |
|-------|------|
| `app_open` | App launched |
| `login` / `signup` | Authentication events |
| `screen_view` | Screen navigation |
| `feature_used` | Key feature interactions |
| `purchase_completed` | Subscription or in-app purchase |
| `error_occurred` | Non-fatal errors (complement to Crashlytics) |

### Analytics Implementation

- Create an `AnalyticsService` class that wraps the analytics SDK
- Log events through the service, never call the SDK directly from controllers
- Register the service in `AppInitializer`
- Respect user privacy - comply with GDPR/privacy requirements

---

## Dio Network Logging

### PrettyDioLogger

| Environment | Configuration |
|-------------|--------------|
| Development | Full logging: request headers, body, response body |
| Staging | Headers only, no body |
| Production | Disabled entirely |

The logger must be conditionally added to Dio interceptors based on the current environment.

---

## Rules

1. **Never use `print()`** - always use Logger
2. **Disable logging in release builds** - no console output in production
3. **Set up Crashlytics in every project** - even if the client doesn't ask for it
4. **Set user identifier on Crashlytics** after login for crash attribution
5. **Analytics is optional** - implement only when the client requires it
6. **Never log sensitive data** - tokens, passwords, personal information
7. **Log meaningful context** - "Login failed: 401 invalid credentials" is useful; "Error occurred" is not
