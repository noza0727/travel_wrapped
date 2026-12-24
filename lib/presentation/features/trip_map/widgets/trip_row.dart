import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/l10n/l10n_formats.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/presentation/common/localized_names.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/journey_palette.dart';

/// One trip in the "Your trips" list: color swatch, title, month and
/// places, and its length.
class TripRow extends StatelessWidget {
  const TripRow({
    super.key,
    required this.journey,
    required this.colors,
    required this.onTap,
  });

  final Journey journey;
  final JourneyColors colors;

  /// Puts this trip in focus.
  final VoidCallback onTap;

  /// Row lengths are rounded to the nearest 10 km.
  static const _kmStep = 10;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final km = (journey.distanceKm / _kmStep).round() * _kmStep;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(MapSizes.rowRadius),
      hoverColor: AppColors.highlight,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: MapSizes.rowPaddingH,
          vertical: MapSizes.rowPaddingV,
        ),
        child: Row(
          children: [
            Container(
              width: MapSizes.swatchWidth,
              height: MapSizes.swatchHeight,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(MapSizes.swatchRadius),
                gradient: LinearGradient(colors: [colors.tint, colors.color]),
              ),
            ),
            const SizedBox(width: MapSizes.rowGap),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    journey.titleIn(context.l10n),
                    style: textTheme.bodyMedium,
                  ),
                  Text(
                    context.l10n.tripMeta(
                      journey.startedAt,
                      journey.placeCount,
                    ),
                    style: textTheme.labelMedium?.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: MapSizes.rowGap),
            Text(
              context.l10n.km(km),
              style: textTheme.labelMedium?.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
