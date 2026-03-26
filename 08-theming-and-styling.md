# 08 - Theming and Styling

## Overview

Every project must have a centralized theming system. Colors, text styles, and spacing are defined once and referenced throughout the app. No hardcoded values in widgets.

---

## Theme Setup

### GetMaterialApp Configuration

The app theme is configured in the `GetMaterialApp` widget:

- Use `ThemeData` with `Material3` enabled (`useMaterial3: true`)
- Set `colorScheme` using `ColorScheme.fromSeed()`
- Set the default `fontFamily`
- Configure `scaffoldBackgroundColor` for the app's base background
- Define button themes, appbar themes, and input decoration themes as needed

---

## Color System

### AppColors Class

All colors are defined as static constants in `core/constants/app_colors.dart`.

### Standard Color Categories

| Category | Purpose | Examples |
|----------|---------|---------|
| Primary | Brand color, main actions | `primaryColor`, `primary500`, `primary800` |
| Secondary | Accent color, highlights | `secondaryColor` |
| Background | Screen backgrounds | `bgColor`, `scaffoldBg` |
| Surface | Card/container backgrounds | `surfaceColor`, `cardBg` |
| Neutral | Text, borders, dividers | `neutral900` (text), `neutral300` (border), `neutral100` (divider) |
| Semantic | Status indicators | `appRed` (error), `appGreen` (success), `appYellow` (warning) |
| Button | Button-specific colors | `btnColor`, `btnDisabledColor` |

### Color Scale Convention

For projects requiring a full color scale, use numeric suffixes:

`primary25`, `primary50`, `primary100`, `primary200`, `primary300`, `primary400`, `primary500`, `primary800`, `primary900`

Lower numbers are lighter, higher numbers are darker.

---

## Typography

### Font Registration

Custom fonts are registered in `pubspec.yaml` under the `fonts:` section with all required weights.

### Standard Font Weights

Register at minimum: Regular (400), Medium (500), Bold (700). Include additional weights as needed by the design system.

### AppTextStyles Class

Text styles are defined in a centralized class (`shared/styles/app_text_styles.dart` or `core/theme/text_theme.dart`):

| Style | Typical Use |
|-------|------------|
| Heading / Display | Screen titles, hero text |
| Title | Section headers |
| Subtitle | Secondary headers |
| Body | Paragraph text, descriptions |
| Label | Form labels, button text |
| Caption | Timestamps, metadata |

Each style defines: font family, font size, font weight, and optionally color and letter spacing.

### Font Family Assignment

- Define font family names as constants in the text styles file
- Reference fonts by constant name, never by raw string

---

## Responsive Design

### FlutterScreenUtil

Mobile apps use `flutter_screenutil` for responsive scaling:

- Initialize with the design size from the UI mockups (e.g., 375x812 or 430x975)
- Use `.w` for width-based scaling
- Use `.h` for height-based scaling
- Use `.sp` for font size scaling
- Use `.r` for radius scaling

### CMS/Web Apps

Web apps use a `Responsive` widget that provides different layouts for:

| Breakpoint | Layout |
|-----------|--------|
| Desktop | Full sidebar + content area |
| Tablet | Collapsible sidebar + content area |
| Mobile | Bottom navigation or drawer |

---

## Spacing

### Spacing Extensions

Use size extensions for consistent spacing:

- Define `SizedBox` extensions on `num` (e.g., `16.height`, `20.width`)
- Use these extensions for vertical and horizontal spacing between widgets
- Do not use arbitrary padding values - stick to the spacing scale

### Standard Spacing Scale

Use multiples of 4 or 8: 4, 8, 12, 16, 20, 24, 32, 40, 48, 56, 64

---

## Asset Management

### Images

- Store in `assets/images/`
- Reference via `AppImages` constants class or FlutterGen
- Use `CachedNetworkImage` for network images with placeholder and error widgets

### Icons

- Prefer SVG icons via `flutter_svg` for scalability
- Store in `assets/icons/` or `assets/images/`
- Use consistent icon sizing across the app

### Animations

- Lottie animations stored in `assets/animations/`
- Referenced via `AppLottieAnimation` constants class

### FlutterGen (Preferred for Mobile Apps)

Use `flutter_gen` to generate type-safe asset accessors. This prevents runtime errors from incorrect asset paths.

---

## Rules

1. **No hardcoded colors in widgets** - all colors come from `AppColors`
2. **No hardcoded text styles in widgets** - all styles come from `AppTextStyles` or theme
3. **No hardcoded font sizes** - use the text style system or `.sp` scaling
4. **No magic number padding/margins** - use spacing constants or extensions
5. **Every project must define its color palette before development begins** - the palette comes from the design system
6. **Screen orientation must be locked** - mobile apps use portrait only, locked via `SystemChrome.setPreferredOrientations`
7. **Dark mode** is not required unless specified in the project requirements
