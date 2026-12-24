import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/presentation/features/recap/bloc/recap_state.dart';

/// Background and ink of each recap slide.
extension RecapSlideStyle on RecapSlide {
  Color get background => switch (this) {
    RecapSlide.days || RecapSlide.busiestDay => AppColors.blue,
    RecapSlide.countries || RecapSlide.trip => AppColors.background,
    RecapSlide.summary => AppColors.recapNight,
    RecapSlide.distance => AppColors.blueDeep,
    RecapSlide.cities => AppColors.primary,
    RecapSlide.photos => AppColors.coral,
    RecapSlide.personality => AppColors.recapViolet,
    RecapSlide.favorite => AppColors.storyBackground,
  };

  /// Whether the slide is dark, so text, bars and status bar go white.
  bool get isDark => switch (this) {
    RecapSlide.days ||
    RecapSlide.busiestDay ||
    RecapSlide.distance ||
    RecapSlide.personality ||
    RecapSlide.favorite ||
    RecapSlide.summary => true,
    _ => false,
  };

  /// Main text color on this slide.
  Color get ink => isDark ? AppColors.textOnPhoto : AppColors.textPrimary;
}
