import 'dart:typed_data';

import 'package:flutter_map/flutter_map.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/entities/journey_stop.dart';
import 'package:travel_wrapped/presentation/common/country_polygons.dart';
import 'package:travel_wrapped/presentation/common/place_label.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/journey_palette.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/pin_labels.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/trip_pin.dart';

/// Photos and places of the pins on screen.
typedef VisiblePins = ({Set<String> photoIds, Set<GeoPoint> places});

/// A [FlutterMap] child with one photo pin per journey, at its longest
/// stop. Pins that would overlap stack, the newer one on top.
class TripPinsLayer extends StatelessWidget {
  const TripPinsLayer({
    super.key,
    required this.journeys,
    required this.palette,
    required this.thumbnails,
    required this.placeNames,
    required this.onVisible,
  });

  /// Journeys newest first.
  final List<Journey> journeys;
  final JourneyPalette palette;
  final Map<String, Uint8List> thumbnails;
  final Map<GeoPoint, String> placeNames;

  /// Called after a frame with what the pins on screen still need.
  final ValueChanged<VisiblePins> onVisible;

  @override
  Widget build(BuildContext context) {
    final camera = MapCamera.of(context);
    final pins = _place(camera);
    final sides = placePinLabels(
      [
        for (final p in pins)
          (at: p.at, name: PlaceLabel.of(p.stop, placeNames)),
      ],
      screen: camera.size,
      style: Theme.of(context).textTheme.labelSmall,
      scaler: MediaQuery.textScalerOf(context),
    );
    final screen = Offset.zero & camera.size;
    final onScreen = [
      for (final pin in pins)
        if (screen.inflate(MapSizes.pin).contains(pin.at)) pin,
    ];
    if (onScreen.isNotEmpty) {
      final visible = (
        photoIds: {
          for (final pin in onScreen) ...[
            pin.stop.coverPhotoId,
            ?pin.stackedId,
          ],
        },
        places: {for (final pin in onScreen) pin.stop.center},
      );
      WidgetsBinding.instance.addPostFrameCallback((_) => onVisible(visible));
    }
    return SizedBox.expand(
      child: Stack(
        children: [
          for (final (i, pin) in pins.indexed.toList().reversed)
            Positioned(
              left: pin.at.dx - MapSizes.pin / 2,
              top: pin.at.dy - MapSizes.pin / 2,
              child: TripPin(
                name: PlaceLabel.of(pin.stop, placeNames),
                ring: palette.of(pin.journey).color,
                photo: thumbnails[pin.stop.coverPhotoId],
                stacked: pin.stackedId == null
                    ? null
                    : (bytes: thumbnails[pin.stackedId]),
                labelSide: sides[i],
              ),
            ),
        ],
      ),
    );
  }

  /// Newest first: a pin within [MapSizes.pinStackDistance] of one already
  /// placed goes behind it instead of getting its own.
  List<_Pin> _place(MapCamera camera) {
    final placed = <_Pin>[];
    for (final journey in journeys) {
      final stop = _longestStop(journey);
      final at = camera.latLngToScreenOffset(stop.center.latLng);
      final hit = placed
          .where((p) => (p.at - at).distance < MapSizes.pinStackDistance)
          .firstOrNull;
      if (hit != null) {
        hit.stackedId ??= stop.coverPhotoId;
      } else {
        placed.add(_Pin(journey, stop, at));
      }
    }
    return placed;
  }

  static JourneyStop _longestStop(Journey journey) =>
      journey.stops.reduce((best, s) => s.dayCount > best.dayCount ? s : best);
}

class _Pin {
  _Pin(this.journey, this.stop, this.at);

  final Journey journey;
  final JourneyStop stop;
  final Offset at;

  /// Cover of the older journey stacked behind this pin.
  String? stackedId;
}
