import 'package:flutter/painting.dart';

/// Every color used in the app, taken from the Claude Design handoff.
class AppColors {
  AppColors._();

  // Brand — the warm yellow "press me" color.
  static const primary = Color(0xFFFFCF3D);
  static const primaryEdge = Color(0xFFE5AE14);
  static const onPrimary = Color(0xFF23201C);

  // Surfaces
  static const background = Color(0xFFFFF8EE);
  static const surface = Color(0xFFFFFFFF);
  static const highlight = Color(0xFFFFF6DE);
  static const photoPlaceholder = Color(0xFFDDDDDD);

  /// Near-opaque white for pills that sit on photos.
  static const surfaceOnPhoto = Color(0xF0FFFFFF);

  /// Background of the selected tab in the bottom tab bar.
  static const tabSelected = Color(0xFFFFF1C2);

  // Photo scrims (dark gradient that keeps white text readable).
  static const scrimTop = Color(0x73000000);
  static const scrimBottom = Color(0x66000000);
  static const scrimClear = Color(0x00000000);

  // Country story (full-screen photos on black).
  static const storyBackground = Color(0xFF000000);
  static const storyScrim = Color(0x80000000);
  static const storyTrack = Color(0x66FFFFFF);
  static const storyCloseBackground = Color(0x40000000);

  /// Darkens the blurred screen behind a photo peek.
  static const previewDim = Color(0x59000000);

  // Dark mode surfaces (the design's device frame tone).
  static const backgroundDark = Color(0xFF1D1B19);
  static const surfaceDark = Color(0xFF2A2724);

  // Text
  static const textPrimary = Color(0xFF23201C);
  static const textSecondary = Color(0xFF8F857B);
  static const textTertiary = Color(0xFF6F665D);
  static const textOnPhoto = Color(0xFFFFFFFF);

  // Accents
  static const sun = Color(0xFFFFE27A);
  static const sunSoft = Color(0xFFFFF0C2);
  static const blue = Color(0xFF2F86F6);
  static const blueDeep = Color(0xFF1B5DB5);
  static const blueTint = Color(0xFFE3F0FF);
  static const blueSoft = Color(0xFFDCEBFF);
  static const coral = Color(0xFFFF6F5E);
  static const coralTint = Color(0xFFFFE1DC);
  static const mapWater = Color(0xFFB5D0EC);

  // Borders
  static const border = Color(0xFFEAE2D5);
  static const borderLight = Color(0xFFEFE8DC);
  static const handle = Color(0xFFE4DDD2);

  // Shadows (warm brown and black at fixed opacities)
  static const shadowWarm12 = Color(0x1F503210);
  static const shadowWarm16 = Color(0x29503210);
  static const shadowWarm18 = Color(0x2E503210);
  static const shadowWarm20 = Color(0x33503210);
  static const shadowWarm24 = Color(0x3D503210);
  static const shadowBrown18 = Color(0x2E3C280A);
  static const shadowBlack15 = Color(0x26000000);
  static const shadowPrimaryGlow = Color(0x66FFBE28);
  static const shadowBlueGlow = Color(0x662F86F6);
}
