import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';

/// Nunito type scale from the design. Exposed to widgets through [TextTheme].
class AppTextStyles {
  AppTextStyles._();

  static const fontFamily = 'Nunito';

  static const _black = FontWeight.w900;
  static const _extraBold = FontWeight.w800;
  static const _tightTracking = -0.5;

  /// Builds the app [TextTheme] with every role tinted [color].
  static TextTheme textTheme(Color color) => TextTheme(
        // Wrapped stat words ("days", "cities").
        displayLarge: _style(64, _black, color, height: 1),
        // Hero headline (Welcome).
        displayMedium: _style(36, _black, color,
            height: 1.08, spacing: _tightTracking),
        // Screen title ("You've been to 3 countries").
        displaySmall: _style(32, _black, color,
            height: 1.08, spacing: _tightTracking),
        // Country name, Loading title.
        headlineLarge: _style(30, _black, color, height: 1.1),
        // Permission headline.
        headlineMedium: _style(27, _black, color, height: 1.15),
        // Sheet title ("Your places").
        headlineSmall: _style(24, _black, color),
        // Day header, Wrapped caption.
        titleLarge: _style(20, _black, color),
        // Pills, list rows.
        titleMedium: _style(18, _black, color),
        // Chips on photos.
        titleSmall: _style(15, _black, color),
        // Secondary copy ("Hey Sam 👋", text buttons).
        bodyLarge: _style(17, _extraBold, color),
        bodyMedium: _style(16, _extraBold, color),
        bodySmall: _style(14, _extraBold, color),
        // Primary button label.
        labelLarge: _style(20, _black, color),
        labelMedium: _style(13, _extraBold, color),
        // Tab bar label.
        labelSmall: _style(12, _black, color),
      );

  static TextStyle _style(
    double size,
    FontWeight weight,
    Color color, {
    double? height,
    double? spacing,
  }) =>
      TextStyle(
        fontFamily: fontFamily,
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
        letterSpacing: spacing,
      );

  /// Light-mode text theme.
  static final light = textTheme(AppColors.textPrimary);

  /// Dark-mode text theme.
  static final dark = textTheme(AppColors.background);
}
