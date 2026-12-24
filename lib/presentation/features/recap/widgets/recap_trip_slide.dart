import 'package:flutter_map/flutter_map.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/core/constants/recap_strings.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/presentation/common/country_polygons.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_map_card.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_motion.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_stat.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/journey_palette.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/trip_routes_layer.dart';

/// Slide 5: the biggest trip, its route drawn like on the Map tab (never
/// from home), with days, places and distance.
class RecapTripSlide extends StatelessWidget {
  const RecapTripSlide({
    super.key,
    required this.trip,
    required this.outlines,
    required this.progress,
  });

  final RecapTrip trip;
  final List<CountryOutline> outlines;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final journey = trip.journey;
    final secondary = textTheme.bodyLarge?.copyWith(
      color: AppColors.textTertiary,
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: RecapSizes.screenInset),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(RecapStrings.biggestTrip, style: secondary),
          Text(
            journey.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: textTheme.displaySmall,
          ),
          Text(
            AppStrings.dateRange(journey.startedAt, journey.endedAt),
            style: secondary,
          ),
          const SizedBox(height: RecapSizes.gap),
          Expanded(
            child: RecapPopIn(
              progress: progress,
              child: RecapMapCard(
                maxZoom: RecapSizes.tripMapMaxZoom,
                fit: [for (final s in journey.stops) s.center.latLng],
                layers: [
                  PolygonLayer(
                    polygons: CountryPolygons.world(outlines, {
                      for (final c in journey.countries) c.code,
                    }),
                  ),
                  TripRoutesLayer(
                    journeys: [journey],
                    palette: JourneyPalette([journey]),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: RecapSizes.gap),
          Wrap(
            spacing: RecapSizes.gap,
            runSpacing: RecapSizes.gap,
            children: [
              for (final (i, label) in [
                RecapStrings.tripDays(journey.dayCount),
                RecapStrings.tripPlaces(journey.placeCount),
                RecapStrings.tripKm(journey.distanceKm.round()),
              ].indexed)
                RecapPopIn(
                  progress: progress,
                  index: i + 3,
                  child: RecapChip(label: label),
                ),
            ],
          ),
          const SizedBox(height: RecapSizes.gap),
          Text(
            RecapStrings.route(trip.placeNames),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: textTheme.titleSmall?.copyWith(
              color: AppColors.textTertiary,
            ),
          ),
        ],
      ),
    );
  }
}
