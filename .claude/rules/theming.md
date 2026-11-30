---
paths:
  - "lib/core/theme/**/*.dart"
  - "lib/core/constants/**/*.dart"
---

# Theming & Design System

> **Travel Wrapped:** the hex values below are examples of the structure only. The real colors, fonts, spacing and radii come from the Claude Design handoff bundle. Never reuse these example values.

All visual constants live in `core/`. Nothing is ever hardcoded in widget files.

## AppColors

```dart
// core/constants/app_colors.dart
class AppColors {
  AppColors._();

  // Brand
  static const primary = Color(0xFF3B6CF8);
  static const onPrimary = Color(0xFFFFFFFF);
  static const primaryContainer = Color(0xFFDBE4FF);

  // Surface
  static const surface = Color(0xFFF5F7FA);
  static const onSurface = Color(0xFF1A1C23);
  static const surfaceVariant = Color(0xFFE8ECF4);

  // Semantic
  static const error = Color(0xFFD94040);
  static const success = Color(0xFF2DA771);
  static const warning = Color(0xFFF59E0B);

  // Text (semantic aliases — use these in widgets, not raw colors)
  static const textPrimary = Color(0xFF1A1C23);
  static const textSecondary = Color(0xFF6B7280);
  static const textDisabled = Color(0xFFB0B7C3);

  // Divider / border
  static const divider = Color(0xFFE5E7EB);
}
```

## AppSizes — 4pt grid

```dart
// core/constants/app_sizes.dart
class AppSizes {
  AppSizes._();

  // Spacing
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const xl = 32.0;
  static const xxl = 48.0;

  // Border radius
  static const radiusSm = 6.0;
  static const radiusMd = 12.0;
  static const radiusLg = 20.0;
  static const radiusFull = 999.0;

  // Elevation
  static const cardElevation = 2.0;
  static const modalElevation = 8.0;

  // Icon sizes
  static const iconSm = 16.0;
  static const iconMd = 24.0;
  static const iconLg = 32.0;

  // Button
  static const buttonHeight = 52.0;
}
```

## AppTheme

```dart
// core/theme/app_theme.dart
class AppTheme {
  AppTheme._();

  static ThemeData light() => ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      primaryContainer: AppColors.primaryContainer,
      surface: AppColors.surface,
      onSurface: AppColors.onSurface,
      error: AppColors.error,
    ),
    textTheme: _textTheme,
    inputDecorationTheme: _inputDecorationTheme,
    elevatedButtonTheme: _elevatedButtonTheme,
    cardTheme: const CardTheme(elevation: AppSizes.cardElevation),
    dividerTheme: const DividerThemeData(color: AppColors.divider, space: 1),
  );

  static ThemeData dark() => ThemeData(
    useMaterial3: true,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      surface: Color(0xFF1A1C23),
      onSurface: Color(0xFFF5F7FA),
      error: AppColors.error,
    ),
    textTheme: _textTheme,
    inputDecorationTheme: _inputDecorationTheme,
    elevatedButtonTheme: _elevatedButtonTheme,
  );

  static const TextTheme _textTheme = TextTheme(
    displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.w700, color: AppColors.textPrimary, height: 1.2),
    titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
    titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
    bodyLarge: TextStyle(fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.textPrimary),
    bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.textPrimary),
    labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.textSecondary),
    labelSmall: TextStyle(fontSize: 11, fontWeight: FontWeight.w400, color: AppColors.textSecondary),
  );

  static final InputDecorationTheme _inputDecorationTheme = InputDecorationTheme(
    filled: true,
    fillColor: AppColors.surface,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      borderSide: const BorderSide(color: AppColors.divider),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSizes.radiusMd),
      borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: AppSizes.md, vertical: AppSizes.sm + 4),
  );

  static final ElevatedButtonThemeData _elevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.onPrimary,
      minimumSize: const Size(double.infinity, AppSizes.buttonHeight),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusMd)),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  );
}
```

## Rules

- `useMaterial3: true` always.
- No `Color(0xFF...)` literals outside of `app_colors.dart`.
- No magic numbers outside of `app_sizes.dart`.
- No inline `TextStyle(...)` in widget files — always `Theme.of(context).textTheme.*`.
- Dark theme is defined in the same `app_theme.dart` file using the same color constants.
- Add `MaterialApp(theme: AppTheme.light(), darkTheme: AppTheme.dark())` — support both modes from day one.
