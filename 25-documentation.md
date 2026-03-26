# 25 - Documentation

## Overview

Documentation requirements are lightweight. The focus is on keeping the README useful and adding project-specific docs only when complexity demands it.

---

## Required Documentation (Every Project)

### README.md

Every project must have an up-to-date README with:

| Section | Content |
|---------|---------|
| **Project Name** | App name and one-line description |
| **Prerequisites** | Flutter version, FVM, Ruby (for Fastlane), Firebase CLI |
| **Setup** | Steps to clone, install dependencies, and run the app |
| **Flavors** | Build commands per flavor (staging, production) |
| **Build & Deploy** | Fastlane commands for TestFlight, Firebase Distribution, Play Store |
| **Architecture** | Brief description or link to this SOP |
| **Environment Variables** | Which `.env` files are needed and where to get them (not the values) |

### README Update Rule

The README must be updated when:

- Build commands change
- New environment variables are added
- Prerequisites change (Flutter version, new tools)
- New team members cannot set up the project from the README alone

---

## Optional Documentation (Based on Project Complexity)

### CLAUDE.md

For projects using AI-assisted development, a `CLAUDE.md` file provides project context:

| Content | Purpose |
|---------|---------|
| Project description | What the app does |
| Architecture notes | Non-obvious patterns or deviations from SOP |
| Key commands | Build, test, deploy commands |
| Important paths | Where to find key files |
| Known issues | Workarounds the AI should be aware of |

### API Documentation

When the project's API is complex or poorly documented externally:

- Maintain an `API_DOCS.md` or equivalent in the `docs/` directory
- Document endpoints, request/response formats, and auth requirements
- Keep it updated when the API changes

### Architecture Decision Records (docs/)

For complex projects, document significant architectural decisions:

- Why a particular package was chosen over alternatives
- Why a specific pattern was adopted
- Trade-offs that were considered
- Stored in a `docs/` directory at the project root

---

## What NOT to Document

- Code that is self-explanatory - clean code is its own documentation
- Every function or class - do not write JSDoc-style comments for everything
- Temporary workarounds without a plan to fix them
- Step-by-step tutorials for standard Flutter operations

---

## In-Code Documentation

### When to Add Comments

| Add Comment | Do Not Comment |
|-------------|---------------|
| Complex business rules that are not obvious from the code | What the code does (the code should be readable) |
| Workarounds with a TODO and reason | Obvious operations |
| API quirks that affect the implementation | Every function signature |
| Regex patterns with explanation | Simple getters/setters |

### TODO Format

When leaving TODOs in code:

`// TODO(author): Description of what needs to be done - TICKET-123`

Always include:
- Who added it
- What needs to be done
- A ticket reference if one exists

---

## Rules

1. **README is mandatory and must be current** - if a new developer cannot set up the project from the README, it is out of date
2. **Update README when build process changes** - this is the first thing a developer reads
3. **CLAUDE.md is recommended** for projects using AI-assisted development
4. **Do not over-document** - the SOP covers architecture; project docs cover project-specific deviations
5. **API docs are optional** but valuable when the backend team does not provide them
6. **Comments explain why, not what** - if code needs a "what" comment, refactor the code
7. **Remove stale documentation** - outdated docs are worse than no docs
