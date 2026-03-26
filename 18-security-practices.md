# 18 - Security Practices

## Overview

Security must be considered at every layer of the application. This document covers secure storage, network security, code protection, and common vulnerability prevention.

---

## Authentication and Token Security

### Token Storage

| Data | Storage | Never Store In |
|------|---------|---------------|
| Access token | FlutterSecureStorage | SharedPreferences, plain text, hardcoded |
| Refresh token | FlutterSecureStorage | SharedPreferences, plain text, hardcoded |
| API keys | `.env` files (not committed) | Dart constants, hardcoded strings |
| User passwords | Never stored locally | Anywhere on device |

### Token Lifecycle

1. On login: store access token and refresh token in secure storage
2. On every request: interceptor reads token from secure storage, adds to header
3. On 401: refresh interceptor exchanges refresh token for new access token
4. On logout: clear all tokens from secure storage
5. On refresh failure: clear session, redirect to login

### Session Management

- Access tokens should have short expiry (15-60 minutes)
- Refresh tokens should have longer expiry (7-30 days)
- Proactive token refresh: refresh the access token when it's within 60 seconds of expiry
- Never expose tokens in logs or error messages

---

## Network Security

### HTTPS

- All production API calls must use HTTPS
- HTTP is only acceptable for local development servers

### Certificate Handling

| Environment | Certificate Policy |
|-------------|-------------------|
| Development | `MyHttpOverrides` (bypass) is acceptable for local testing |
| Staging | Standard certificate validation |
| Production | Standard certificate validation, consider certificate pinning |

### MyHttpOverrides

The `MyHttpOverrides` class that bypasses certificate validation must:

- Only be active in development builds
- Be conditionally applied based on the current flavor
- Never ship in production builds

### API Key Protection

- API keys for third-party services (Agora, Google Maps, Firebase) must be in `.env` files
- `.env` files must be in `.gitignore`
- Use `flutter_dotenv` to load keys at runtime
- For Android: use `gradle.properties` or `local.properties` for keys that need to be in the manifest
- For iOS: use `.xcconfig` files for keys that need to be in Info.plist

---

## Code Protection

### Obfuscation

Production builds must use Dart obfuscation:

| Platform | Flag |
|----------|------|
| Android | `--obfuscate --split-debug-info=build/debug-info/` |
| iOS | `--obfuscate --split-debug-info=build/debug-info/` |

Store the `debug-info` output for crash symbolication with Crashlytics.

### ProGuard (Android)

Enable ProGuard/R8 for release builds to shrink and obfuscate Java/Kotlin code:

- Configure `proguard-rules.pro` with rules for Firebase, Dio, and other libraries
- Enable in `build.gradle`: `minifyEnabled true`, `shrinkResources true`

---

## Data Security

### Sensitive Data in Logs

Never log:

- Tokens (access, refresh, FCM)
- Passwords or credentials
- Personal user data (email, phone, address)
- API keys or secrets
- Full request/response bodies containing user data

### PrettyDioLogger

The Dio logger must be:

- Only active in debug builds
- Configured to NOT log request/response bodies in staging (headers only)
- Completely disabled in production

### Clipboard and Screenshots

For apps handling sensitive data (financial, health):

- Consider disabling screenshots on sensitive screens using platform-specific flags
- Clear clipboard after paste operations on password fields

---

## Input Validation

### Client-Side Validation

All user input must be validated before submission:

| Input | Validation |
|-------|-----------|
| Email | Format validation (regex) |
| Password | Minimum length, complexity rules |
| Phone | Format and length validation |
| Free text | Maximum length, sanitize HTML if rendered |
| Numbers | Range validation, type checking |
| URLs | Format validation, whitelist allowed schemes |

### Server-Side Validation

Client-side validation is for UX only. Never trust it for security. The API must validate all input independently.

### Injection Prevention

- Never construct SQL queries from user input (not applicable for most Flutter apps, but relevant for SQLite)
- Never render untrusted HTML without sanitization (use `flutter_html` with sanitization)
- Never construct URLs from user input without encoding

---

## Dependency Security

### Package Audit

- Review new package dependencies before adding them
- Check package popularity, maintenance status, and last update
- Prefer packages from verified publishers on pub.dev
- Run `flutter pub outdated` monthly to check for updates
- Update packages with known vulnerabilities promptly

### Minimum Package Criteria

Before adding a new dependency:

| Check | Threshold |
|-------|-----------|
| Pub points | 100+ |
| Likes | 50+ (for core dependencies) |
| Last updated | Within 12 months |
| Publisher | Verified preferred |
| License | MIT, BSD, or Apache 2.0 |

---

## Platform-Specific Security

### Android

- Set `android:allowBackup="false"` in AndroidManifest for apps with sensitive data
- Use `android:networkSecurityConfig` to enforce HTTPS in production
- Set appropriate `minSdkVersion` (24+) for security patches

### iOS

- Enable App Transport Security (ATS) - do not disable for production
- Set `NSAllowsArbitraryLoads` to `false` in production Info.plist
- Use Keychain via FlutterSecureStorage for token storage

---

## Rules

1. **Never hardcode secrets** (API keys, tokens, passwords) in Dart files
2. **Never log sensitive data** - tokens, passwords, personal information
3. **Production builds must use HTTPS only** - no HTTP exceptions
4. **Remove `MyHttpOverrides`** from production builds or gate it behind a flavor check
5. **Obfuscate production builds** - always use `--obfuscate` flag
6. **`.env` files must be gitignored** - never commit secrets to version control
7. **Audit dependencies** before adding - check for known vulnerabilities
8. **Validate all user input** on both client and server
9. **Store debug-info** from obfuscated builds for crash symbolication
