import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/core/constants/recap_strings.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_motion.dart';

/// Slide 4: "12 cities in 4 countries" over a mosaic of city photos,
/// mixing countries.
class RecapCitiesSlide extends StatelessWidget {
  const RecapCitiesSlide({
    super.key,
    required this.recap,
    required this.photos,
    required this.progress,
  });

  final TravelRecap recap;
  final Map<String, Uint8List> photos;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final count = recap.cities.length;
    final more = count - recap.featuredCities.length;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: RecapSizes.screenInset),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: RecapSizes.numberTopClear),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                RecapCountUp(
                  value: count,
                  progress: progress,
                  style: textTheme.displayLarge?.copyWith(
                    fontSize: RecapSizes.numberMd,
                    height: RecapSizes.numberLineHeight,
                    letterSpacing: RecapSizes.numberTracking,
                  ),
                ),
                const SizedBox(width: RecapSizes.gap),
                Text(
                  RecapStrings.citiesWord(count),
                  style: textTheme.displayLarge?.copyWith(
                    color: AppColors.blueDeep,
                  ),
                ),
              ],
            ),
          ),
          Text(
            RecapStrings.inCountries(recap.countries.length),
            style: textTheme.titleLarge,
          ),
          const SizedBox(height: RecapSizes.gapLg),
          Expanded(
            child: _Mosaic(recap: recap, photos: photos, progress: progress),
          ),
          if (more > 0) ...[
            const SizedBox(height: RecapSizes.gap),
            Text(
              RecapStrings.moreCities(more),
              style: textTheme.titleMedium?.copyWith(
                color: AppColors.textTertiary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Featured cities as photo tiles, [RecapSizes.cityColumns] to a row,
/// sharing the height.
class _Mosaic extends StatelessWidget {
  const _Mosaic({
    required this.recap,
    required this.photos,
    required this.progress,
  });

  final TravelRecap recap;
  final Map<String, Uint8List> photos;
  final Animation<double> progress;

  @override
  Widget build(BuildContext context) {
    final cities = recap.featuredCities;
    const columns = RecapSizes.cityColumns;
    return Column(
      children: [
        for (var row = 0; row * columns < cities.length; row++) ...[
          if (row > 0) const SizedBox(height: RecapSizes.tileGap),
          Expanded(
            child: Row(
              children: [
                for (var col = 0; col < columns; col++) ...[
                  if (col > 0) const SizedBox(width: RecapSizes.tileGap),
                  Expanded(
                    child: row * columns + col < cities.length
                        ? RecapPopIn(
                            progress: progress,
                            index: row * columns + col,
                            child: _Tile(
                              city: cities[row * columns + col],
                              photo:
                                  photos[cities[row * columns + col].photoId],
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.city, required this.photo});

  final RecapCity city;
  final Uint8List? photo;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final image = photo;
    return ClipRRect(
      borderRadius: BorderRadius.circular(RecapSizes.tileRadius),
      child: Stack(
        fit: StackFit.expand,
        children: [
          if (image == null)
            const ColoredBox(color: AppColors.photoPlaceholder)
          else
            Image.memory(
              image,
              fit: BoxFit.cover,
              gaplessPlayback: true,
              errorBuilder: (_, _, _) =>
                  const ColoredBox(color: AppColors.photoPlaceholder),
            ),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.scrimClear, AppColors.storyScrim],
              ),
            ),
          ),
          Positioned(
            left: RecapSizes.tileInset,
            right: RecapSizes.tileInset,
            bottom: RecapSizes.tileInset,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  RecapStrings.city(city.country.flag, city.name),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleMedium?.copyWith(
                    color: AppColors.textOnPhoto,
                  ),
                ),
                Text(
                  RecapStrings.cityDays(city.dayCount),
                  maxLines: 1,
                  style: textTheme.bodySmall?.copyWith(color: AppColors.sun),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
