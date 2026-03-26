# 06 - Models and Data

## Overview

Data models represent the structure of API responses and entities. Mobile apps use **Freezed** for immutable, generated models. CMS apps may use manual `fromJson`/`toJson` methods for simplicity.

---

## Mobile App Standard: Freezed Models

### Why Freezed

- Generates immutable classes with `copyWith`, equality, and hashing
- Generates `fromJson` and `toJson` via `json_serializable`
- Eliminates boilerplate and reduces human error
- Enforces null safety at the model level

### Model File Structure

Each model file contains:

1. The Freezed class annotation
2. Factory constructor with `@JsonKey` annotations for field mapping
3. `fromJson` factory for deserialization

### Generated Files

Every Freezed model generates two companion files:

- `feature_model.freezed.dart` - immutable class implementation
- `feature_model.g.dart` - JSON serialization

These files must be regenerated after model changes using `build_runner`.

### JsonKey Usage

Use `@JsonKey(name: "api_field_name")` when the API field name differs from the Dart property name. Always use camelCase for Dart properties.

---

## CMS App Standard: Manual Models

CMS apps may use manually written models for faster iteration:

- Class with nullable fields
- `fromJson` constructor that reads from `Map<String, dynamic>`
- `toJson` method that writes to `Map<String, dynamic>`
- No code generation required

---

## API Response Wrapper

Most APIs return a standard wrapper structure:

| Field | Type | Purpose |
|-------|------|---------|
| `status` | `bool` | Whether the request succeeded |
| `message` | `String` | Human-readable message |
| `statusCode` | `int` | HTTP-like status code |
| `data` | `dynamic` | The actual payload (object or list) |

Models should reflect this wrapper. The `data` field is typed to the specific entity model.

---

## Model Organization

### Placement Rules

| Scope | Location |
|-------|----------|
| Feature-specific model | `features/[feature]/data/model/` |
| Shared across 2+ features | `features/common/data/models/` or `app/data/models/` |
| CMS models | `app/data/models/` or `models/` |

### Naming Conventions

| Type | Convention | Example |
|------|-----------|---------|
| API response wrapper | `*_response.dart` | `login_response.dart` |
| Entity/data model | `*_model.dart` or `*_data.dart` | `user_model.dart`, `player_data.dart` |
| Request body model | `*_request.dart` | `create_account_request.dart` |

---

## Nested Models

When an API response contains nested objects or arrays, each nested structure gets its own class within the same file (for small models) or a separate file (for complex models).

### Decision Guide

- **Same file**: The nested model is only used within this response and has fewer than 10 fields
- **Separate file**: The nested model is shared across multiple responses or has complex structure

---

## Serialization Rules

1. **All model fields must be nullable** (`Type?`) unless the field is guaranteed by the API contract
2. **Use `@JsonKey` for snake_case to camelCase mapping** - API fields are typically snake_case, Dart fields must be camelCase
3. **Date fields should be stored as `String`** and formatted in the presentation layer using extensions
4. **Enum fields should use `@JsonKey(unknownEnumValue: ...)` or String parsing** to handle unexpected values from the API
5. **List fields should default to empty list** (`[]`) rather than null when possible
6. **Never use `dynamic` as a field type** unless the API genuinely returns unstructured data - always type your fields

---

## Code Generation Commands

For projects using Freezed:

| Command | Purpose |
|---------|---------|
| `dart run build_runner build` | Generate once |
| `dart run build_runner build --delete-conflicting-outputs` | Generate and overwrite conflicts |
| `dart run build_runner watch` | Watch for changes and regenerate |

Generated files (`*.freezed.dart`, `*.g.dart`) should be committed to version control to avoid requiring build_runner on every checkout.

---

## Migration Path

When upgrading a CMS app or older mobile app to Freezed models:

1. Create the Freezed model alongside the existing manual model
2. Update the remote source to use the new model
3. Update the controller to use the new model
4. Remove the old manual model
5. Run build_runner to generate the new files
