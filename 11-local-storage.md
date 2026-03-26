# 11 - Local Storage

## Overview

Local storage is managed through wrapper classes that abstract the underlying storage mechanism. Sensitive data uses secure storage; non-sensitive data uses SharedPreferences.

---

## Storage Types

| Storage | Package | Purpose |
|---------|---------|---------|
| SharedPreferences | `shared_preferences` | App settings, cached data, non-sensitive user info |
| FlutterSecureStorage | `flutter_secure_storage` | Tokens, passwords, sensitive credentials |
| GetStorage | `get_storage` | Lightweight key-value for feature flags, UI state |

---

## Wrapper Classes

### AppSharedPref

Wraps SharedPreferences with typed getter/setter methods:

| Method Category | Examples |
|----------------|---------|
| String | `setStringValue(key, value)`, `getStringValue(key)` |
| Bool | `saveBoolValue(key, value)`, `getBoolValue(key)` |
| Int | `saveIntValue(key, value)`, `getIntValue(key)` |
| List | `saveStringListValue(key, values)`, `getListValue(key)` |
| Clear | `clearAll()` |

### Preferences (Secure)

Wraps FlutterSecureStorage for sensitive data:

| Method Category | Examples |
|----------------|---------|
| Access Token | `getAccessToken()`, `saveAccessToken(token)` |
| Refresh Token | `getRefreshToken()`, `saveRefreshToken(token)` |
| User Data | `saveUserModel(json)`, `getUserModel()` |
| Session | `clearSessionData()` |

---

## Standard Storage Keys

### Authentication Keys

| Key | Storage | Purpose |
|-----|---------|---------|
| `access_token` / `auth_key` | Secure | JWT bearer token |
| `refresh_token` | Secure | Token refresh credential |
| `is_login` | SharedPref | Boolean login state |
| `user_id` | SharedPref | Current user ID |
| `fcm_token` | SharedPref | Firebase messaging device token |

### User Data Keys

| Key | Storage | Purpose |
|-----|---------|---------|
| `user_model` | SharedPref | Serialized user profile JSON |
| `email` | SharedPref | User email (for display, not auth) |
| `name` | SharedPref | User display name |
| `profile_pic` | SharedPref | Profile image URL |

### App State Keys

| Key | Storage | Purpose |
|-----|---------|---------|
| `theme_color` | SharedPref | Selected theme color |
| `onboarding_complete` | SharedPref | Whether onboarding was shown |
| `selected_language` | SharedPref | App language preference |

---

## Initialization

SharedPreferences must be initialized asynchronously before the app renders:

1. Call `SharedPreferences.getInstance()` in `AppInitializer`
2. Pass the instance to `AppSharedPref` constructor
3. Register `AppSharedPref` with `Get.put(permanent: true)`

FlutterSecureStorage can be instantiated directly and registered similarly.

---

## Rules

1. **Tokens must always go in FlutterSecureStorage** - never store auth tokens in SharedPreferences
2. **Storage keys must be defined as constants** - no raw strings scattered through the codebase
3. **Wrapper classes are mandatory** - no direct `SharedPreferences.getInstance()` calls outside the wrapper
4. **Clear all storage on logout** - call `clearAll()` or `clearSessionData()` during the logout flow
5. **Do not store large data** in SharedPreferences - it is not a database; use SQLite or Hive for large datasets
6. **Storage wrappers must be registered globally** in `AppInitializer` with `permanent: true`
7. **Cached user data must be refreshed** on app launch - do not rely solely on stored data for critical display
