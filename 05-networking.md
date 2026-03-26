# 05 - Networking

## Overview

All projects use **Dio** as the HTTP client. The API layer is abstracted through a `DioApiClient` wrapper class with interceptor chains for authentication, logging, and error handling.

---

## DioApiClient

The API client is a singleton registered globally during app initialization. It wraps Dio and provides typed HTTP methods.

### Standard Methods

| Method | Purpose |
|--------|---------|
| `get(endpoint, {queryParams})` | GET requests |
| `post(endpoint, {body})` | POST requests with JSON or FormData |
| `put(endpoint, {body})` | PUT requests |
| `delete(endpoint)` | DELETE requests |
| `patch(endpoint, {body})` | PATCH requests |
| `download(url, savePath)` | File downloads |

### Configuration

| Setting | Standard Value |
|---------|---------------|
| Connect timeout | 20-30 seconds |
| Receive timeout | 30-60 seconds |
| Content-Type | `application/json` |
| Accept | `application/json` |

---

## Interceptor Chain

Interceptors are added to Dio in a specific order. Each interceptor has a single responsibility.

### Standard Interceptor Order (Mobile Apps)

1. **AuthInterceptor** - Adds `Authorization: Bearer {token}` header to every request
2. **TokenRefreshInterceptor** - Intercepts 401 responses, refreshes the access token using the refresh token, retries the original request
3. **TimezoneInterceptor** - Adds the device timezone header for server-side date handling
4. **PrettyDioLogger** - Logs request/response details (debug builds only)

### Standard Interceptor Order (CMS Apps)

CMS apps may use a simplified interceptor chain:

1. **AuthInterceptor** - Bearer token header
2. **PrettyDioLogger** - Logging

### Token Refresh Flow

1. API returns 401
2. TokenRefreshInterceptor catches the error
3. Calls the refresh token endpoint
4. On success: updates stored tokens, retries the original request with the new token
5. On failure: clears session, navigates to login screen

---

## API Endpoints

All endpoints are defined as static constants in a centralized file.

### Mobile Apps

Endpoints are defined in `core/network/endpoints.dart` as static string constants grouped by feature.

### CMS Apps

Endpoints are defined in `network/network_string.dart` as top-level constants.

### Rules for Endpoints

1. **Endpoint strings do not include the base URL** - the base URL comes from the environment config
2. **Endpoint strings do not start with `/`** - the base URL ends with `/`
3. **Query parameters are not part of the endpoint string** - pass them via the `queryParams` parameter
4. **Group endpoints by feature** using comments or separate sections

---

## Remote Source Pattern

Each feature's remote source encapsulates all API calls for that feature.

### Mobile App Standard

- Remote source receives `DioApiClient` via constructor injection
- Each method returns `Either<AppError, T>` using the dartz package
- The right side contains the parsed model on success
- The left side contains an `AppError` on failure
- All API errors are caught and mapped to `ApiErrorResponse` or `InternalAppError`

### CMS App Standard

- Controllers may call the API client directly (no separate remote source class)
- Response handling is done inline in the controller method
- Errors are caught and shown via `DialogHelper`

---

## Error Handling at the Network Level

### Error Hierarchy

| Error Type | When |
|-----------|------|
| `ApiErrorResponse` | Server returned an error (4xx, 5xx) with a message |
| `InternalAppError` | Unexpected error in the app (parsing failure, null response) |
| `ApiConnectionRefusedError` | Network unavailable, socket exception |
| `ApiNotRespondingException` | Request timed out |

### HTTP Status Code Handling

| Code | Action |
|------|--------|
| 200, 201 | Success - parse response |
| 400, 422 | Validation error - extract message from response body |
| 401 | Unauthenticated - trigger token refresh or logout |
| 403 | Forbidden - clear session, redirect to login |
| 500 | Server error - show generic error message |
| Timeout | Show connectivity error |
| SocketException | Show no internet message |

---

## File Upload

File uploads use `FormData` with `MultipartFile` via Dio.

- Image uploads should compress the image before uploading
- Video uploads should compress and generate a thumbnail
- Upload progress can be tracked via Dio's `onSendProgress` callback
- The upload endpoint returns the file URL in the response

---

## Rules

1. **Never make HTTP calls outside of the Remote Source or API client** - no raw Dio or http calls in controllers or widgets
2. **Always set timeouts** - unbound requests can hang indefinitely
3. **Bearer tokens must come from secure storage** - never hardcode tokens
4. **Use interceptors for cross-cutting concerns** - do not repeat auth header logic in every request
5. **Base URLs must come from environment configuration** - never hardcode URLs in the API client
6. **Log network requests only in debug mode** - PrettyDioLogger must be conditional
7. **File uploads must use FormData** - do not base64-encode files in JSON bodies
8. **CancelToken should be used** for requests that may need to be cancelled (search, screen exit)
