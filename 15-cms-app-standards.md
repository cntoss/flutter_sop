# 15 - CMS App Standards

## Overview

Flutter CMS (web) applications follow a simplified version of the mobile architecture. CMS apps are admin dashboards for managing content, users, and application data. They prioritize rapid development and content management workflows.

---

## How CMS Apps Differ from Mobile Apps

| Aspect | Mobile App | CMS App |
|--------|-----------|---------|
| Architecture | Clean Architecture per feature | Simplified MVC per module |
| Models | Freezed (generated) | Manual fromJson/toJson |
| DI | Bindings per route | Global controller registration |
| Error handling | Either pattern (dartz) | Try-catch in controllers |
| Routing | Named routes with bindings | Direct widget navigation or simple named routes |
| Responsive | FlutterScreenUtil | Responsive widget (desktop/tablet/mobile) |
| Orientation | Portrait locked | Landscape/responsive |
| State complexity | Feature-scoped controllers | Fewer, broader controllers |

---

## CMS Folder Structure

```
lib/
├── app/
│   ├── core/
│   │   └── errors/
│   ├── data/
│   │   ├── models/                    # All models in one location
│   │   └── sources/                   # Remote sources (if needed)
│   └── modules/
│       ├── [module_name]/
│       │   ├── controllers/
│       │   │   └── module_controller.dart
│       │   ├── views/
│       │   │   └── module_screen.dart
│       │   └── widgets/
│       │       └── module_widget.dart
│       └── ...
├── controllers/                       # Global controllers (user, home, settings)
├── network/
│   ├── base_client.dart
│   └── network_string.dart
├── utils/
│   ├── app_color.dart
│   ├── app_images.dart
│   ├── consts.dart
│   ├── dialog_helper.dart
│   └── utils.dart
├── widgets/                           # Shared widgets
│   ├── common_button.dart
│   ├── custom_text_field.dart
│   ├── responsive.dart
│   ├── menu.dart
│   └── header_search.dart
└── main.dart
```

---

## CMS Navigation Pattern

### Sidebar Menu

CMS apps use a persistent sidebar menu with a content area:

- The sidebar lists all modules/sections
- Clicking a menu item updates the content area
- Navigation is managed by a page index in the controller
- Use `IndexedStack` or `PageView` to preserve state across sections

### Auth Flow

1. App starts at a Get Started / Login page
2. On successful login, navigate to the main dashboard (clear stack)
3. The dashboard contains the sidebar menu and content area
4. Logout clears session and returns to login

---

## CMS Controller Pattern

CMS controllers are broader than mobile controllers. A single controller may manage:

- CRUD operations for a content type
- List state (loading, data, pagination)
- Form state (create/edit mode, form values)
- Selected item for detail view

### Standard CMS Controller Structure

1. Observable data list
2. Observable selected item (for detail/edit view)
3. Form controllers (TextEditingController for form fields)
4. CRUD methods: `getAll()`, `create()`, `update()`, `delete()`
5. Pagination: `currentPage`, `loadMore()`

---

## CMS API Calls

CMS controllers may call the API client directly without a separate remote source class. This is acceptable because:

- CMS modules are simpler with straightforward CRUD operations
- The additional abstraction layer adds complexity without benefit for admin tools
- CMS apps are maintained by the same team that builds them

### API Call Pattern in CMS Controllers

1. Show loading via `DialogHelper.showLoading()` or state variable
2. Call `BaseClient().get()` or `BaseClient().post()`
3. Check response status code
4. Parse response with `Model.fromJson()`
5. Update observable list/item
6. Hide loading
7. On error: show error dialog

---

## CMS-Specific Widgets

| Widget | Purpose |
|--------|---------|
| `Responsive` | Desktop/tablet/mobile layout switcher |
| `Menu` / `Sidebar` | Navigation menu with module links |
| `HeaderSearch` | Top bar with search and user info |
| `DataTable` / `PaginatedList` | Tabular data display with actions |
| `FormDialog` | Create/edit dialog with form fields |
| `ConfirmDialog` | Delete confirmation |
| `RichTextEditor` | HTML content editing (Quill) |
| `ImageUploader` | Image pick and upload component |
| `CategoryDropdown` | Dropdown for content categories |

---

## Web-Specific Considerations

### Scroll Behavior

Override the default scroll behavior for web to support drag scrolling:

- Use a custom `MaterialScrollBehavior` subclass
- Enable `PointerDeviceKind.mouse` in `dragDevices`

### Platform Detection

Use conditional logic for platform-specific behavior:

- Image picker: use `image_picker_web` for web, `image_picker` for mobile
- File handling: web uses blobs, mobile uses file paths

### CORS and HTTP Overrides

- Development builds may need HTTP certificate overrides (`MyHttpOverrides`)
- Remove these in production
- Ensure the API server has proper CORS headers for web requests

---

## Rules

1. **CMS apps may use simplified architecture** but must still follow the module-based organization
2. **Global controller registration is acceptable** for CMS apps since they have a single navigation context
3. **Manual models are acceptable** for CMS apps to speed up development
4. **Controllers may call the API client directly** without a remote source layer
5. **Every CMS must have a responsive layout** - it should work on both desktop and tablet screens
6. **CRUD operations must include confirmation dialogs** for destructive actions (delete, deactivate)
7. **CMS apps must use the same theming system** as mobile apps (centralized colors, text styles)
8. **Auth token handling must follow the same standards** as mobile apps (secure storage, interceptors)
