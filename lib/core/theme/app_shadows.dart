import 'package:flutter/painting.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';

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
}
