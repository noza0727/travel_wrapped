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
    this.compact = false,
    this.maxLines,
  });

  final String label;
  final Color color;
  final Color textColor;
  final List<BoxShadow> shadows;
  final EdgeInsetsGeometry padding;

  /// Smaller text, for pills sitting on photo cards.
  final bool compact;

  /// Lines before the label ends in "…"; unlimited when `null`.
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppSizes.radiusFull),
        boxShadow: shadows,
      ),
      child: Text(
        label,
        maxLines: maxLines,
        overflow: maxLines == null ? null : TextOverflow.ellipsis,
        style: (compact ? textTheme.titleSmall : textTheme.titleMedium)
            ?.copyWith(color: textColor),
      ),
    );
  }
}
