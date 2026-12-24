import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/core/constants/recap_strings.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_motion.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_personality_slide.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_stat.dart';

/// The future share card: the fave photo as a banner, every number on a
/// tile in its slide's colour, the personality and the flags. Nothing on
/// it says where home is.
class RecapSummaryCard extends StatelessWidget {
  const RecapSummaryCard({
    super.key,
    required this.recap,
    required this.favePhoto,
    required this.progress,
  });

  final TravelRecap recap;
  final Uint8List? favePhoto;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final personality = recap.personality;
    final tiles = [
      (recap.dayCount, RecapStrings.daysLabel, AppColors.blue),
      (recap.countries.length, RecapStrings.countriesLabel, AppColors.primary),
      (recap.cities.length, RecapStrings.citiesLabel, AppColors.coral),
      (recap.distanceKm.round(), RecapStrings.kmLabel, AppColors.blueDeep),
      (recap.photoCount, RecapStrings.photosLabel, AppColors.recapViolet),
      (recap.flightCount, RecapStrings.flightsLabel, AppColors.sun),
    ];
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(RecapSizes.summaryRadius),
        boxShadow: AppShadows.photoHero,
      ),
      child: Padding(
        padding: const EdgeInsets.all(RecapSizes.summaryPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Banner(recap: recap, photo: favePhoto),
            const SizedBox(height: RecapSizes.summaryTileGap),
            for (var row = 0; row < tiles.length; row += 2) ...[
              if (row > 0) const SizedBox(height: RecapSizes.summaryTileGap),
              Row(
                children: [
                  for (final i in [row, row + 1]) ...[
                    if (i > row)
                      const SizedBox(width: RecapSizes.summaryTileGap),
                    Expanded(
                      child: RecapPopIn(
                        progress: progress,
                        index: i,
                        child: _Tile(
                          value: tiles[i].$1,
                          label: tiles[i].$2,
                          color: tiles[i].$3,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
            const SizedBox(height: RecapSizes.gap),
            if (personality != null)
              Text(
                RecapStrings.summaryPersonality(
                  personality.emoji,
                  personality.label,
                ),
                style: textTheme.titleMedium,
              ),
            const SizedBox(height: AppSizes.xs),
            Text(
              [for (final c in recap.countries) c.flag].join(' '),
              style: textTheme.headlineSmall,
            ),
          ],
        ),
      ),
    );
  }
}

/// The fave photo with the title over it and a "Fave spot" chip.
class _Banner extends StatelessWidget {
  const _Banner({required this.recap, required this.photo});

  final TravelRecap recap;
  final Uint8List? photo;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final image = photo;
    final favorite = recap.favorite;
    return ClipRRect(
      borderRadius: BorderRadius.circular(RecapSizes.summaryBannerRadius),
      // At least the banner height; taller when big text needs it.
      child: Stack(
        children: [
          const Positioned.fill(child: ColoredBox(color: AppColors.blue)),
          if (image != null)
            Positioned.fill(
              child: Image.memory(
                image,
                fit: BoxFit.cover,
                gaplessPlayback: true,
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
            ),
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [AppColors.scrimClear, AppColors.storyScrim],
                ),
              ),
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(
              minHeight: RecapSizes.summaryBanner,
              minWidth: double.infinity,
            ),
            child: IntrinsicHeight(
              child: Padding(
                padding: const EdgeInsets.all(RecapSizes.summaryBannerPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (favorite != null)
                      RecapChip(
                        label: RecapStrings.summaryFave(
                          favorite.country.flag,
                          favorite.name,
                        ),
                      ),
                    const Spacer(),
                    Text(
                      RecapStrings.title,
                      style: textTheme.headlineSmall?.copyWith(
                        color: AppColors.textOnPhoto,
                      ),
                    ),
                    Text(
                      RecapStrings.acrossTrips(
                        recap.tripCount,
                        recap.firstYear,
                      ),
                      style: textTheme.titleSmall?.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.value, required this.label, required this.color});

  final int value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final dark = ThemeData.estimateBrightnessForColor(color) == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(RecapSizes.summaryTileRadius),
      ),
      child: Padding(
        padding: const EdgeInsets.all(RecapSizes.summaryTilePadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                AppStrings.grouped(value),
                style: textTheme.displaySmall?.copyWith(
                  fontSize: RecapSizes.summaryNumber,
                  color: dark ? AppColors.textOnPhoto : AppColors.textPrimary,
                ),
              ),
            ),
            Text(
              label,
              style: textTheme.bodySmall?.copyWith(
                color: dark
                    ? AppColors.recapTileLabelOnDark
                    : AppColors.textTertiary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
