import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/theme/text_styles.dart';

/// Light and dark [ThemeData] built from the design tokens.
class AppTheme {
  AppTheme._();

  /// Dark status-bar icons, for the cream background.
  static const overlayOnLight = SystemUiOverlayStyle.dark;

  /// Light status-bar icons, for photos and dark screens.
  static const overlayOnDark = SystemUiOverlayStyle.light;

  static ThemeData light() => _build(
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      secondary: AppColors.blue,
      onSecondary: AppColors.surface,
      tertiary: AppColors.coral,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
      onSurfaceVariant: AppColors.textSecondary,
      outline: AppColors.border,
      outlineVariant: AppColors.borderLight,
      error: AppColors.coral,
    ),
    background: AppColors.background,
    textTheme: AppTextStyles.light,
  );

  static ThemeData dark() => _build(
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      secondary: AppColors.blue,
      onSecondary: AppColors.surface,
      tertiary: AppColors.coral,
      surface: AppColors.surfaceDark,
      onSurface: AppColors.background,
      onSurfaceVariant: AppColors.textSecondary,
      outline: AppColors.textTertiary,
      outlineVariant: AppColors.textTertiary,
      error: AppColors.coral,
    ),
    background: AppColors.backgroundDark,
    textTheme: AppTextStyles.dark,
  );

  static ThemeData _build({
    required Brightness brightness,
    required ColorScheme colorScheme,
    required Color background,
    required TextTheme textTheme,
  }) => ThemeData(
    useMaterial3: true,
    brightness: brightness,
    fontFamily: AppTextStyles.fontFamily,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: background,
    textTheme: textTheme,
    splashFactory: NoSplash.splashFactory,
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: AppColors.blue,
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.textSecondary,
        minimumSize: const Size.fromHeight(AppSizes.textButtonHeight),
        textStyle: textTheme.bodyLarge,
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.textPrimary,
      contentTextStyle: textTheme.bodyMedium?.copyWith(
        color: AppColors.textOnPhoto,
        fontWeight: FontWeight.w900,
      ),
      actionTextColor: AppColors.primary,
      shape: const StadiumBorder(),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSizes.radiusXl),
        ),
      ),
    ),
  );
}
