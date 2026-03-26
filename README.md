# Flutter Standard Operating Procedure (SOP)

**Company:** Unotech — [https://unotechno.com/](https://unotechno.com/)

**Prepared by:** Santosh Adhikari, Flutter Team Lead

Company-standard architecture, coding patterns, and best practices for Flutter mobile and CMS applications.

---

## Architecture and Structure

| Document | Description |
|----------|-------------|
| [01 - Project Structure](01-project-structure.md) | Standard folder structure for mobile and CMS apps |
| [02 - Architecture](02-architecture.md) | Clean Architecture layers, repository pattern, data flow |
| [03 - State Management](03-state-management.md) | GetX controller standards, reactive state, and lifecycle |
| [04 - Dependency Injection](04-dependency-injection.md) | Bindings, registration patterns, and scoping |

## Data and Networking

| Document | Description |
|----------|-------------|
| [05 - Networking](05-networking.md) | Dio client, interceptors, error handling, and API structure |
| [06 - Models and Data](06-models-and-data.md) | Freezed models, serialization, and data layer standards |
| [10 - Error Handling](10-error-handling.md) | Either pattern, error hierarchy, and user-facing feedback |
| [11 - Local Storage](11-local-storage.md) | SharedPreferences, secure storage, and caching |

## UI and Presentation

| Document | Description |
|----------|-------------|
| [07 - Routing and Navigation](07-routing-and-navigation.md) | GetX named routes, deep linking, and navigation patterns |
| [08 - Theming and Styling](08-theming-and-styling.md) | Theme configuration, colors, typography, and responsive design |
| [13 - Shared Utilities](13-shared-utilities.md) | Extensions, helpers, constants, and reusable widgets |
| [22 - Accessibility](22-accessibility.md) | Touch targets, contrast, semantic labels |

## Services and Integration

| Document | Description |
|----------|-------------|
| [09 - Environment and Flavors](09-environment-and-flavors.md) | Build flavors, environment configuration, and secrets |
| [12 - Firebase Integration](12-firebase-integration.md) | Notifications, Firestore, Crashlytics, and authentication |
| [21 - Logging and Analytics](21-logging-and-analytics.md) | Logger, Crashlytics, analytics tracking |

## Quality and Process

| Document | Description |
|----------|-------------|
| [14 - Clean Code Practices](14-clean-code-practices.md) | Naming, formatting, file organization, and code review |
| [17 - Testing Strategy](17-testing-strategy.md) | Practical minimum testing for rapid development |
| [18 - Security Practices](18-security-practices.md) | Token security, network security, code protection |
| [19 - Performance Guidelines](19-performance-guidelines.md) | Widget optimization, image handling, list performance |

## Tooling and Delivery

| Document | Description |
|----------|-------------|
| [20 - CI/CD and Release](20-cicd-and-release.md) | Fastlane setup, TestFlight, Firebase Distribution, Play Store |
| [23 - Mason Bricks](23-mason-bricks.md) | Code generation templates for standard architecture |
| [24 - Package Version Policy](24-package-version-policy.md) | Adding, updating, and auditing dependencies |
| [25 - Documentation](25-documentation.md) | README standards, CLAUDE.md, when to document |

## App-Type Specific

| Document | Description |
|----------|-------------|
| [15 - CMS App Standards](15-cms-app-standards.md) | Specific standards for Flutter web CMS applications |
| [16 - New Project Checklist](16-new-project-checklist.md) | Step-by-step checklist for bootstrapping a new project |

---

*This SOP is derived from patterns across company Flutter projects*
