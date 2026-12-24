import 'package:flutter/painting.dart';

import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';

/// Soft warm shadows used by cards, pills, badges and buttons.
class AppShadows {
  AppShadows._();

  /// Small lift for flag badges and round icons.
  static const badge = [
    BoxShadow(
      color: AppColors.shadowBlack15,
      offset: Offset(0, AppSizes.shadowEdgeY),
      blurRadius: AppSizes.shadowSmBlur,
    ),
  ];

  /// Floating white pills ("📍 Ubud").
  static const pill = [
    BoxShadow(
      color: AppColors.shadowWarm18,
      offset: Offset(0, AppSizes.shadowMdY),
      blurRadius: AppSizes.shadowMdBlur,
    ),
  ];

  /// Tilted photo cards.
  static const photo = [
    BoxShadow(
      color: AppColors.shadowWarm20,
      offset: Offset(0, AppSizes.shadowLgY),
      blurRadius: AppSizes.shadowLgBlur,
    ),
  ];

  /// The front-most photo card in a stack.
  static const photoRaised = [
    BoxShadow(
      color: AppColors.shadowWarm24,
      offset: Offset(0, AppSizes.shadowXlY),
      blurRadius: AppSizes.shadowXlBlur,
    ),
  ];

  /// Large hero photo (Permission screen).
  static const photoHero = [
    BoxShadow(
      color: AppColors.shadowWarm20,
      offset: Offset(0, AppSizes.shadowXlY),
      blurRadius: AppSizes.shadowXxlBlur,
    ),
  ];

  /// Photos stacked behind the main one.
  static const photoSoft = [
    BoxShadow(
      color: AppColors.shadowWarm16,
      offset: Offset(0, AppSizes.shadowSoftY),
      blurRadius: AppSizes.shadowSoftBlur,
    ),
  ];

  /// Small white chips ("🇮🇩 Indonesia found!").
  static const chip = [
    BoxShadow(
      color: AppColors.shadowWarm12,
      offset: Offset(0, AppSizes.shadowChipY),
      blurRadius: AppSizes.shadowChipBlur,
    ),
  ];

  /// Blue round badge with a glow.
  static const blueBadge = [
    BoxShadow(
      color: AppColors.shadowBlueGlow,
      offset: Offset(0, AppSizes.shadowMdY),
      blurRadius: AppSizes.badgeGlowBlur,
    ),
  ];

  /// Primary button: solid 3D edge plus a yellow glow.
  static const primaryButton = [
    BoxShadow(
      color: AppColors.primaryEdge,
      offset: Offset(0, AppSizes.buttonDepth),
    ),
    BoxShadow(
      color: AppColors.shadowPrimaryGlow,
      offset: Offset(0, AppSizes.glowY),
      blurRadius: AppSizes.glowBlur,
    ),
  ];

  /// Primary button while pressed: the edge sinks in.
  static const primaryButtonPressed = [
    BoxShadow(
      color: AppColors.primaryEdge,
      offset: Offset(0, AppSizes.buttonDepthPressed),
    ),
  ];

  /// Big country trip cards on Home.
  static const tripCard = [
    BoxShadow(
      color: AppColors.shadowWarm18,
      offset: Offset(0, AppSizes.shadowLgY),
      blurRadius: AppSizes.shadowLgBlur,
    ),
  ];

  /// Floating bottom tab bar.
  static const tabBar = [
    BoxShadow(
      color: AppColors.shadowBrown18,
      offset: Offset(0, AppSizes.shadowSoftY),
      blurRadius: AppSizes.shadowLgBlur,
    ),
  ];

  /// Tilted photos on the recap slides.
  static const recapPhoto = [
    BoxShadow(
      color: AppColors.shadowBlack25,
      offset: Offset(0, AppSizes.shadowLgY),
      blurRadius: AppSizes.shadowLgBlur,
    ),
  ];
}
