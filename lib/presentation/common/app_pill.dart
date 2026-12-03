import 'package:material_ui/material_ui.dart';

import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';

/// Floating rounded label, e.g. "📍 Ubud" or "🇮🇩 Bali found!".
class AppPill extends StatelessWidget {
  const AppPill({
    super.key,
    required this.label,
    this.color = AppColors.surface,
    this.textColor = AppColors.textPrimary,
    this.shadows = AppShadows.pill,
    this.padding = const EdgeInsets.symmetric(
      horizontal: AppSizes.pillPaddingH,
      vertical: AppSizes.pillPaddingV,
    ),
  });

  final String label;
  final Color color;
  final Color textColor;
  final List<BoxShadow> shadows;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppSizes.radiusFull),
        boxShadow: shadows,
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.titleMedium
            ?.copyWith(color: textColor),
      ),
    );
  }
}
