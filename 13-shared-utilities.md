# 13 - Shared Utilities

## Overview

Shared utilities provide reusable functionality across all features. They are organized by category in `core/utils/`, `core/extension/`, and `shared/`.

---

## Extensions

### Standard Extensions

Every project should define the following extensions:

| Extension | On | Purpose |
|-----------|----|---------|
| ThemeContext | `BuildContext` | Quick access to theme, media query, screen size |
| DateExtension | `DateTime` / `String` | Date formatting (dd MMM yyyy, HH:mm, relative time) |
| StringExtension | `String` | Capitalization, truncation, initials extraction |
| SizeExtension | `num` | `16.height` → `SizedBox(height: 16)`, `20.width` → `SizedBox(width: 20)` |

### Extension File Organization

- Define extensions in `core/extension/`
- Export all extensions from a single barrel file (`extensions.dart`)
- Import the barrel file where needed

---

## Validators

### AppValidators Class

Centralized form validation logic:

| Validator | Purpose |
|-----------|---------|
| Email | Valid email format |
| Password | Minimum length, complexity requirements |
| Required | Non-empty field |
| Phone | Valid phone number format |
| Confirm password | Matches the password field |
| Name | Non-empty, alphabetic characters |

Validators return a nullable String: `null` for valid, error message for invalid.

---

## Dialog and Feedback Utilities

### DialogHelper

| Method | Purpose |
|--------|---------|
| `showLoading()` | Show a centered loading spinner overlay |
| `hideLoading()` | Dismiss the loading overlay |
| `showErrorDialog(title, description)` | Show an alert dialog with error details |
| `showConfirmationDialog(title, message)` | Show a yes/no confirmation dialog |
| `showPermissionDialog(description)` | Show a dialog explaining why a permission is needed |

### Snackbar / Toast

| Method | Purpose |
|--------|---------|
| `showSnackBar(message, color)` | Show a colored toast at the bottom of the screen |
| `Get.snackbar(title, message)` | GetX snackbar with title and body |

Use Fluttertoast for simple messages. Use GetX snackbar for messages that need a title.

---

## Image and File Utilities

### Image Handling

| Utility | Purpose |
|---------|---------|
| Pick from camera | Launch camera, return file |
| Pick from gallery | Open gallery, return file |
| Crop image | Crop picked image to aspect ratio |
| Compress image | Reduce file size before upload |
| XFile to File conversion | Convert platform-specific file types |

### File Upload Utilities

| Utility | Purpose |
|---------|---------|
| Upload with progress | Track upload percentage |
| Multipart form data | Convert file to FormData for Dio |

---

## Date and Time Utilities

### Standard Date Formats

| Format | Example | Use Case |
|--------|---------|----------|
| `dd MMM yyyy` | 26 Mar 2026 | Display dates |
| `HH:mm` | 14:30 | Display times |
| `hh:mm a` | 02:30 PM | Display times (12-hour) |
| `dd/MM/yyyy` | 26/03/2026 | Form inputs |
| `yyyy-MM-dd` | 2026-03-26 | API requests |

### Utility Methods

| Method | Purpose |
|--------|---------|
| `formatDateTimeToMMM(dateString)` | Parse ISO string to "dd MMM yyyy" |
| `formatDateTimeToHHMM(dateTime)` | Format time to "hh:mm a" |
| `calculateAge(birthDate)` | Calculate age from birth date string |
| `parseTimeStamp(milliseconds)` | Convert Unix timestamp to formatted string |

---

## Permission Services

### Standard Permissions

| Permission | Package |
|-----------|---------|
| Camera | `permission_handler` |
| Gallery / Photos | `permission_handler` |
| Location | `permission_handler` + `geolocator` |
| Notifications | `permission_handler` |
| Microphone | `permission_handler` |

### Permission Flow

1. Check if permission is granted
2. If not granted, show explanation dialog
3. Request permission
4. If denied permanently, show settings dialog directing user to app settings

---

## Logger

### Standard Logger Setup

Use the `logger` package with pretty printing:

| Level | When to Use |
|-------|-------------|
| `logger.d()` | Debug information during development |
| `logger.i()` | Important information (API responses, state changes) |
| `logger.w()` | Warnings (deprecated usage, fallback paths) |
| `logger.e()` | Errors (caught exceptions, failed operations) |

Logger output must be disabled in release builds.

---

## Reusable Widgets

### Standard Common Widgets

Every project should have these in `features/common/` or `shared/widgets/`:

| Widget | Purpose |
|--------|---------|
| `CommonButton` | Primary action button with loading state |
| `CustomTextField` | Standard text input with label, validation, and styling |
| `CustomAppBar` | App bar with consistent styling and back navigation |
| `CachedImageView` | Network image with placeholder and error handling |
| `NoRecordFound` | Empty state display for lists |
| `GenderDropdown` | Gender selection dropdown (if applicable) |
| `CustomSearchField` | Search input with debounce |

### Widget Rules

1. All common widgets must accept customization via parameters (color, size, text)
2. Common widgets must not contain business logic
3. Common widgets must handle their own loading and error states where applicable
4. Use `const` constructors wherever possible for performance
