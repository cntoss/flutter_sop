# 23 - Mason Bricks

## Overview

Mason is a template generator used across company projects. Mason bricks automate the creation of boilerplate code for features, screens, controllers, and other repeating patterns. Using bricks ensures every team member generates code that follows the SOP.

---

## Why Mason

- Eliminates copy-paste errors when creating new features
- Enforces the standard folder structure and file naming
- Saves time on repetitive boilerplate
- New team members can generate correct architecture from day one

---

## Project Setup

### Required Files

```
project_root/
├── mason.yaml                  # Lists brick sources
├── mason-lock.json             # Locked brick versions
└── bricks/                     # Local brick definitions
    ├── feature/
    │   ├── brick.yaml
    │   └── __brick__/
    ├── model/
    │   ├── brick.yaml
    │   └── __brick__/
    └── screen/
        ├── brick.yaml
        └── __brick__/
```

### mason.yaml

Lists all bricks available to the project - both local bricks (in `bricks/`) and remote bricks (from Git or brickhub.dev).

---

## Standard Company Bricks

### feature Brick

Generates a complete feature module following the standard architecture.

**Input variables:**

| Variable | Description | Example |
|----------|-------------|---------|
| `name` | Feature name (snake_case) | `manage_budget` |

**Generated output:**

```
features/{name}/
├── data/
│   ├── model/
│   │   └── {name}_model.dart
│   ├── source/
│   │   └── {name}_remote_source.dart
│   └── repository/
│       └── {name}_repository.dart
└── presentation/
    ├── controllers/
    │   ├── {name}_controller.dart
    │   └── {name}_bindings.dart
    ├── screens/
    │   └── {name}_screen.dart
    └── widgets/
```

### model Brick

Generates a Freezed model file with the standard structure.

**Input variables:**

| Variable | Description | Example |
|----------|-------------|---------|
| `name` | Model name (snake_case) | `user_profile` |

**Generated output:**

```
{name}_model.dart
{name}_model.freezed.dart    # After build_runner
{name}_model.g.dart          # After build_runner
```

### screen Brick

Generates a screen file with controller reference and standard scaffold.

**Input variables:**

| Variable | Description | Example |
|----------|-------------|---------|
| `name` | Screen name (snake_case) | `edit_profile` |
| `controller` | Controller class name | `EditProfileController` |

---

## CMS Module Brick

For CMS apps, a simplified brick generates the CMS module structure:

**Generated output:**

```
modules/{name}/
├── controllers/
│   └── {name}_controller.dart
├── views/
│   └── {name}_screen.dart
└── widgets/
```

---

## Using Mason

### Commands

| Command | Purpose |
|---------|---------|
| `mason init` | Initialize Mason in the project |
| `mason get` | Download/update all bricks |
| `mason make feature` | Generate a new feature from the feature brick |
| `mason make model` | Generate a new model from the model brick |
| `mason list` | List available bricks |

### Adding a New Brick

1. Create a directory under `bricks/` with the brick name
2. Add `brick.yaml` with variables and description
3. Add template files under `__brick__/` using Mustache syntax
4. Register in `mason.yaml`
5. Run `mason get`

---

## Maintaining Bricks

### When to Update Bricks

- When the SOP architecture changes (e.g., adding repository layer)
- When new patterns are adopted company-wide
- When team feedback identifies missing boilerplate

### Brick Versioning

- Lock brick versions in `mason-lock.json`
- Update bricks in all active projects when the standard changes
- Keep bricks in a shared Git repository if used across multiple projects

---

## Rules

1. **Every project must have Mason configured** with at least the `feature` brick
2. **New features should be generated via Mason** before manual coding begins
3. **Bricks must reflect the current SOP** - update bricks when architecture changes
4. **Brick templates must not contain business logic** - only structure and boilerplate
5. **Team members should not modify the generated structure** - if a different structure is needed, update the brick
6. **Shared bricks** should be maintained in a central repository accessible to all projects
