# 01 - Project Structure

## Overview

All Flutter projects must follow a **feature-based modular structure** with clear separation between core infrastructure and feature modules. This structure scales from small CMS apps to large mobile applications.

---

## Standard Mobile App Structure

```
lib/
├── core/                              # Core infrastructure (shared across all features)
│   ├── build_variants/                # Flavor entry points
│   ├── config/                        # App configuration and environment setup
│   ├── constants/                     # App-wide constants
│   │   ├── app_colors.dart
│   │   ├── app_constant.dart
│   │   ├── app_endpoints.dart
│   │   ├── app_images.dart
│   │   └── app_lottie_animation.dart
│   ├── device_info/                   # Device utilities
│   ├── enum/                          # Shared enums (TheStates)
│   ├── extension/                     # Dart extensions
│   │   ├── extensions.dart
│   │   ├── date_extension.dart
│   │   └── string_extension.dart
│   ├── navigation/                    # Navigation keys and middleware
│   ├── network/                       # Dio client, interceptors, error handling
│   │   ├── api_client.dart
│   │   ├── endpoints.dart
│   │   ├── interceptors/
│   │   │   ├── auth_interceptor.dart
│   │   │   ├── token_refresh_interceptor.dart
│   │   │   └── timezone_interceptor.dart
│   │   └── errors/
│   │       └── app_error.dart
│   ├── preferences/                   # Local storage wrappers
│   │   ├── shared_pref.dart
│   │   └── preferences.dart
│   ├── push_notification/             # Firebase notification setup
│   ├── routes/                        # Route definitions
│   │   └── app_routes.dart
│   ├── services/                      # Platform services (permissions, auth)
│   ├── theme/                         # App theming
│   │   ├── app_theme.dart
│   │   └── text_theme.dart
│   ├── usecase/                       # Base use case class (if applicable)
│   ├── utils/                         # Logger, validators, helpers
│   │   ├── logger.dart
│   │   ├── app_validators.dart
│   │   └── dialog_helper.dart
│   └── widgets/                       # Core reusable widgets
│
├── features/                          # Feature modules
│   ├── app/                           # App initialization and root bindings
│   │   ├── app_initializer.dart
│   │   └── app_bindings.dart
│   ├── common/                        # Shared feature components
│   │   ├── presentation/
│   │   │   ├── controller/
│   │   │   │   └── global_controller.dart
│   │   │   └── widgets/
│   │   │       ├── common_button.dart
│   │   │       ├── custom_text_field.dart
│   │   │       ├── custom_app_bar.dart
│   │   │       └── cached_image_view.dart
│   │   └── data/
│   │       └── models/                # Shared models used across features
│   ├── [feature_name]/                # One directory per feature
│   │   ├── data/
│   │   │   ├── model/
│   │   │   │   └── feature_model.dart
│   │   │   ├── source/
│   │   │   │   └── feature_remote_source.dart
│   │   │   └── repository/
│   │   │       └── feature_repository.dart
│   │   └── presentation/
│   │       ├── controllers/
│   │       │   ├── feature_controller.dart
│   │       │   └── feature_bindings.dart
│   │       ├── screens/
│   │       │   └── feature_screen.dart
│   │       └── widgets/
│   │           └── feature_widget.dart
│   └── ...
│
├── shared/                            # Cross-cutting shared code
│   ├── styles/                        # Text styles, typography
│   ├── utils/                         # Common utilities
│   └── widgets/                       # Generic reusable widgets
│
├── gen/                               # Generated code (FlutterGen, Freezed)
├── main.dart                          # App entry point
└── flavors.dart                       # Flavor enum definition
```

---

## Standard CMS (Web) App Structure

CMS apps follow a simplified version of the same structure:

```
lib/
├── app/
│   ├── core/
│   │   └── errors/
│   ├── data/
│   │   ├── models/
│   │   └── sources/
│   └── modules/
│       ├── [module_name]/
│       │   ├── controllers/
│       │   ├── views/
│       │   └── widgets/
│       └── ...
├── controllers/                       # Global controllers
├── network/                           # API client and endpoints
├── utils/                             # Utilities and constants
├── widgets/                           # Shared widgets
└── main.dart
```

---

## Rules

1. **Every feature gets its own directory** under `features/` (mobile) or `modules/` (CMS)
2. **No business logic in `core/`** - core is infrastructure only
3. **No cross-feature imports between feature modules** - shared code goes in `features/common/` or `shared/`
4. **Generated files** go in `gen/` and must be gitignored appropriately
5. **One file per class** - no multi-class files except for small related data classes within a model file
6. **Feature directories must contain both `data/` and `presentation/`** subdirectories for mobile apps
7. **CMS apps may use a simplified `controllers/` + `views/` pattern** within each module
8. **Assets** are organized by type: `assets/images/`, `assets/fonts/`, `assets/env/`, `assets/animations/`

---

## Naming Conventions for Files and Directories

| Item | Convention | Example |
|------|-----------|---------|
| Directories | snake_case | `create_account/`, `push_notification/` |
| Dart files | snake_case | `login_controller.dart`, `user_model.dart` |
| Feature directories | snake_case (noun or verb_noun) | `forgot_password/`, `manage_budget/` |
| Model files | snake_case ending with `_model.dart` or `_response.dart` | `login_response.dart` |
| Controller files | snake_case ending with `_controller.dart` | `home_controller.dart` |
| Bindings files | snake_case ending with `_bindings.dart` | `login_bindings.dart` |
| Screen files | snake_case ending with `_screen.dart` | `splash_screen.dart` |
| Widget files | snake_case ending with `_widget.dart` | `net_wealth_widget.dart` |
| Repository files | snake_case ending with `_repository.dart` | `login_repository.dart` |
| Remote source files | snake_case ending with `_remote_source.dart` | `chat_remote_source.dart` |

---

## When to Create a New Feature vs. Extend an Existing One

- **New feature**: If the functionality has its own screen(s), its own API endpoints, and its own state
- **Extend existing**: If the functionality is a sub-screen or tab within an existing feature
- **Shared widget**: If a UI component is used by 2+ features, move it to `features/common/` or `shared/`
