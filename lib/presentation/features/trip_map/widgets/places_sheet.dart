import 'dart:typed_data';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_icons.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/l10n/l10n_formats.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/core/router/app_routes.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/entities/journey_stop.dart';
import 'package:travel_wrapped/presentation/common/localized_names.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/pages/place_gallery_page.dart';
import 'package:travel_wrapped/presentation/common/place_label.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/map_round_button.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/map_sheet.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/place_photos_preview.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/place_row.dart';

/// The "Your places" sheet for the trip in focus: its title, dates and
/// days, stat tiles (countries · places · km) and its places in date order.
/// Tapping a place picks it on the map too and shows a peek at its photos
/// with an arrow to its gallery. The close button goes back to all trips.
class PlacesSheet extends StatelessWidget {
  const PlacesSheet({
    super.key,
    required this.journey,
    required this.placeIndex,
    required this.onPlace,
    required this.onClose,
    required this.onNeedPhotos,
    required this.onGalleryClosed,
    required this.thumbnails,
    required this.placeNames,
    required this.bottomPadding,
    this.collapse,
  });

  final Journey journey;

  /// The picked place's index in [Journey.places], highlighted.
  final int? placeIndex;

  /// Called with a place's index when its row is tapped.
  final ValueChanged<int> onPlace;

  /// Closes the trip, back to all trips.
  final VoidCallback onClose;

  /// Called with photo IDs whose thumbnails the strip needs.
  final ValueChanged<List<String>> onNeedPhotos;

  /// Called back from a place's gallery, where its pin photo may have
  /// changed.
  final VoidCallback onGalleryClosed;
  final Map<String, Uint8List> thumbnails;
  final Map<GeoPoint, String> placeNames;

  /// Room left under the list for the floating tab bar.
  final double bottomPadding;

  /// Lets the page shrink the sheet; see [MapSheet.collapse].
  final SheetCollapse? collapse;

  /// Trip lengths are rounded to the nearest 10 km, as in the trip list.
  static const _kmStep = 10;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final countries = journey.countries.length;
    final places = journey.placeCount;
    final km = (journey.distanceKm / _kmStep).round() * _kmStep;
    return MapSheet(
      collapse: collapse,
      bottomPadding: bottomPadding,
      header: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                journey.titleIn(context.l10n),
                style: textTheme.headlineSmall,
              ),
            ),
            const SizedBox(width: MapSizes.backGap),
            MapRoundButton(
              icon: AppIcons.close,
              label: context.l10n.closeTrip,
              color: AppColors.highlight,
              shadows: const [],
              onTap: onClose,
            ),
          ],
        ),
        Text(
          context.l10n.tripDates(
            journey.startedAt,
            journey.endedAt,
            journey.dayCount,
          ),
          style: textTheme.bodySmall?.copyWith(color: AppColors.textTertiary),
        ),
        const SizedBox(height: MapSizes.sheetGap),
        // Tiles share the tallest one's height when a number shrinks.
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _StatTile(
                value: countries,
                label: context.l10n.countriesLabel(countries),
              ),
              const SizedBox(width: MapSizes.tileGap),
              _StatTile(value: places, label: context.l10n.placesLabel(places)),
              const SizedBox(width: MapSizes.tileGap),
              _StatTile(value: km, label: context.l10n.kmLabel),
            ],
          ),
        ),
        const SizedBox(height: MapSizes.sheetGap),
        Text(context.l10n.yourPlaces, style: textTheme.titleMedium),
      ],
      rows: [
        for (final (i, stop) in journey.places.indexed) ...[
          PlaceRow(
            name: PlaceLabel.of(stop, placeNames, context.l10n),
            stop: stop,
            photo: thumbnails[stop.pinPhotoId],
            highlighted: i == placeIndex,
            onTap: () => onPlace(i),
          ),
          // A peek at the picked place's photos, right under its row.
          if (i == placeIndex) _buildStrip(context, stop),
        ],
      ],
    );
  }

  Widget _buildStrip(BuildContext context, JourneyStop stop) {
    final name = PlaceLabel.of(stop, placeNames, context.l10n);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: MapSizes.stripGap),
      child: PlacePhotosPreview(
        key: ValueKey(stop.coverPhotoId),
        place: name,
        photoIds: stop.photoIds,
        thumbnails: thumbnails,
        onNeed: onNeedPhotos,
        onOpen: () async {
          // Typed, so it matches what the gallery route reads back.
          final PlaceGalleryArgs args = (
            photoIds: stop.photoIds,
            automaticPinId: stop.coverPhotoId,
            title: name,
            subtitle: context.l10n.galleryMeta(
              stop.firstTakenAt,
              stop.lastTakenAt,
              stop.photoCount,
            ),
          );
          await context.push(AppRoutes.gallery, extra: args);
          onGalleryClosed();
        },
      ),
    );
  }
}

/// A number over its label on a soft blue tile.
class _StatTile extends StatelessWidget {
  const _StatTile({required this.value, required this.label});

  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: MapSizes.tilePaddingH,
          vertical: MapSizes.tilePaddingV,
        ),
        decoration: BoxDecoration(
          color: AppColors.blueTint,
          borderRadius: BorderRadius.circular(MapSizes.tileRadius),
        ),
        // Big numbers and large text shrink to fit a narrow tile.
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.topLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l10n.number(value),
                style: textTheme.headlineSmall?.copyWith(
                  color: AppColors.blueDeep,
                ),
              ),
              Text(
                label,
                style: textTheme.labelMedium?.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
