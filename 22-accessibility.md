# 22 - Accessibility

## Overview

Accessibility ensures the app is usable by people with disabilities. While not every project requires full WCAG compliance, following basic accessibility practices improves usability for all users and is required for government or enterprise clients.

---

## Baseline Accessibility (All Projects)

These practices cost nothing extra and should be followed in every project:

### Touch Targets

- Minimum tap target size: 48x48 logical pixels
- Buttons, icons, and interactive elements must meet this minimum
- Add padding to small icons to increase the tap area

### Color Contrast

- Text must have sufficient contrast against its background
- Do not rely on color alone to convey meaning (e.g., use icons + color for error states)
- Semantic colors (red for error, green for success) should be paired with text or icons

### Text Scaling

- Use `sp` units (via ScreenUtil) or relative font sizes
- Test the app with system font size set to largest
- Ensure layouts do not break with larger text

### Semantic Labels

- All images with meaning should have a `semanticLabel`
- Decorative images should use `excludeFromSemantics: true`
- Icon buttons should have `tooltip` property set

---

## Enhanced Accessibility (When Client Requires)

### Screen Reader Support

- Use `Semantics` widget to provide meaningful labels for complex widgets
- Ensure logical focus order (top-to-bottom, left-to-right)
- Test with TalkBack (Android) and VoiceOver (iOS)
- Use `MergeSemantics` to group related elements

### Keyboard Navigation (Web/Desktop)

- All interactive elements must be focusable
- Tab order must follow visual order
- Focus indicators must be visible

### WCAG Compliance

If the client requires WCAG 2.1 AA compliance:

- Contrast ratio: 4.5:1 for normal text, 3:1 for large text
- All functionality available via keyboard
- Form errors clearly identified and described
- Time limits have user control

---

## Rules

1. **Minimum 48x48 tap targets** - applies to every project
2. **Never use color as the only indicator** - pair with icons or text
3. **Set semantic labels on meaningful images** - helps screen readers
4. **Test with large system font size** - at least once before release
5. **Full accessibility is client-driven** - implement WCAG compliance only when specified
6. **Accessibility does not slow development** - the baseline practices above are habits, not features
