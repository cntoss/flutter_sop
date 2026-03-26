# 17 - Testing Strategy

## Overview

The company prioritizes **rapid application development**. Testing is encouraged but not enforced at a high coverage level. The focus is on protecting critical paths and preventing regressions in core logic, not achieving full test coverage.

---

## Testing Approach: Practical Minimum

| Level | Priority | When Required |
|-------|----------|---------------|
| **Model Tests** | Low effort, high value | Recommended for complex models with nested parsing |
| **Utility/Validator Tests** | Low effort, high value | Recommended - these are reused everywhere |
| **Repository Tests** | Medium effort | Recommended for features involving payment, auth, or data transformation |
| **Controller Tests** | Medium effort | Optional - write for complex state logic only |
| **Widget Tests** | Higher effort | Optional - only for critical reusable components |
| **Integration Tests** | High effort | Only for payment flows or client-mandated flows |

---

## What Should Be Tested (Priority Order)

### Priority 1: Test If Time Allows

- **Validators** (email, password, phone) - small, fast, prevent embarrassing bugs
- **Model parsing** for critical entities (user, auth, payment) - catches API contract changes
- **Utility functions** (date formatting, currency formatting) - used everywhere

### Priority 2: Test for Complex Features

- **Repositories** that combine multiple sources or have caching logic
- **Controllers** with complex state machines (multi-step flows, payment states)
- **Auth flow** - login, token refresh, logout

### Priority 3: Test Only If Client Requires

- Full widget tests for screens
- Integration tests for user flows
- Performance/load testing

---

## Test File Organization

```
test/
├── models/
│   └── user_model_test.dart
├── utils/
│   └── app_validators_test.dart
├── features/
│   └── login/
│       └── login_repository_test.dart
└── integration/                          # Only if required
    └── payment_flow_test.dart
```

---

## Mocking

| Dependency | Mock With |
|-----------|-----------|
| Remote Sources | `mocktail` - mock API responses |
| Repositories | `mocktail` - mock data layer for controller tests |
| SharedPreferences | `SharedPreferences.setMockInitialValues()` |

Keep mocking simple. If setting up mocks takes longer than writing the feature, skip the test.

---

## Test Naming

Use descriptive names: `should [expected] when [condition]`

Example: `should return error when email is empty`

---

## CI Integration

- Run `flutter test` in CI if tests exist
- Do not block PR merges on coverage thresholds
- Failing tests must be fixed before merge (do not commit broken tests)

---

## Rules

1. **Tests are encouraged, not enforced** - rapid delivery takes priority
2. **If you write tests, write them for the highest-value areas first** - validators, models, auth
3. **Do not write tests that are harder to maintain than the code they test**
4. **A failing test must be fixed or removed** - stale failing tests are worse than no tests
5. **New team members should write tests as a learning exercise** - it helps them understand the codebase
6. **CMS apps do not require tests** unless the client specifically requests them
7. **Payment and subscription features should have repository tests** - money flows must be reliable
