import 'package:flutter_map/flutter_map.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/entities/journey_stop.dart';
import 'package:travel_wrapped/presentation/common/country_polygons.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/journey_palette.dart';

/// One photo pin on screen: the stop whose photo and name it shows, and
/// the photo of another stop stacked behind it, if any.
class MapPin {
  MapPin({
    required this.journey,
    required this.stop,
    required this.at,
    required this.ring,
  });

  final Journey journey;
  final JourneyStop stop;
  final Offset at;

  /// Ring color; the pin holding a trip's last place wears its full color.
  Color ring;

  /// Cover photo stacked behind this pin.
  String? stackedId;

  /// Every stop this pin stands for: [stop] first, then any merged into it.
  late final members = [stop];
}

/// All trips: one pin per journey at its longest stop, newest first. A pin
/// within [MapSizes.pinStackDistance] of one already placed goes behind it.
List<MapPin> tripPins(
  MapCamera camera,
  List<Journey> journeys,
  JourneyPalette palette,
) {
  final placed = <MapPin>[];
  for (final journey in journeys) {
    final stop = journey.stops.reduce(
      (best, s) => s.dayCount > best.dayCount ? s : best,
    );
    final at = camera.latLngToScreenOffset(stop.center.latLng);
    final hit = _near(placed, at, MapSizes.pinStackDistance);
    if (hit != null) {
      hit.stackedId ??= stop.pinPhotoId;
    } else {
      placed.add(
        MapPin(
          journey: journey,
          stop: stop,
          at: at,
          ring: palette.of(journey).color,
        ),
      );
    }
  }
  return placed;
}

/// All trips, adapting to zoom: a pin at each place, longest stays
/// first, newest trip first. A place within [MapSizes.pinStackDistance]
/// of a pin already placed joins it, its photo behind (another trip's
/// photo stacks behind too). Zoomed out, each trip folds into one pin at
/// its longest stay; zooming in, its places come apart with their photos.
List<MapPin> overviewPins(
  MapCamera camera,
  List<Journey> journeys,
  JourneyPalette palette,
) {
  final placed = <MapPin>[];
  for (final journey in journeys) {
    final stops = [...journey.places]
      ..sort((a, b) => b.dayCount.compareTo(a.dayCount));
    for (final stop in stops) {
      final at = camera.latLngToScreenOffset(stop.center.latLng);
      final hit = _near(placed, at, MapSizes.pinStackDistance);
      if (hit != null) {
        hit.stackedId ??= stop.pinPhotoId;
        if (hit.journey == journey) hit.members.add(stop);
        continue;
      }
      placed.add(
        MapPin(
          journey: journey,
          stop: stop,
          at: at,
          ring: palette.of(journey).color,
        ),
      );
    }
  }
  return placed;
}

/// One trip in focus: a pin at each of its places, in date order. Places
/// closer than [MapSizes.pinMergeDistance] on screen share the earlier
/// one's pin, with the later photo behind it; the data stays apart.
List<MapPin> stopPins(
  MapCamera camera,
  Journey journey,
  JourneyPalette palette,
) {
  final colors = palette.of(journey);
  final places = journey.places;
  final departure = journey.legs.firstOrNull?.isDeparture ?? false;
  final first = departure ? 1 : 0;
  final legs = journey.stops.length - 1 + first;
  final placed = <MapPin>[];
  for (final stop in places) {
    final at = camera.latLngToScreenOffset(stop.center.latLng);
    final hit = _near(placed, at, MapSizes.pinMergeDistance);
    final last = identical(stop, places.last);
    if (hit != null) {
      hit.stackedId ??= stop.pinPhotoId;
      hit.members.add(stop);
      if (last) hit.ring = colors.color;
      continue;
    }
    final index = journey.stops.indexOf(stop) + first;
    placed.add(
      MapPin(
        journey: journey,
        stop: stop,
        at: at,
        ring: last
            ? colors.color
            : JourneyPalette.along(colors, legs == 0 ? 1 : index / legs),
      ),
    );
  }
  return placed;
}

MapPin? _near(List<MapPin> pins, Offset at, double distance) =>
    pins.where((p) => (p.at - at).distance < distance).firstOrNull;
