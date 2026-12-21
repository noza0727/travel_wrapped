import 'dart:ui';

import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/entities/journey_stop.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/journey_palette.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/map_pins.dart';

import '../../helpers/journey_fixtures.dart';

JourneyStop _stop(Place place, int days) => JourneyStop(
  center: place.at,
  country: place.country,
  firstTakenAt: DateTime(2025, 6),
  lastTakenAt: DateTime(2025, 6, days),
  dayCount: days,
  photoCount: 5,
  coverPhotoId: '${place.at.latitude}',
  photoIds: const [],
);

/// Penang (2 days) → Kuala Lumpur (4 days) → Krabi (2 days).
final _trip = Journey(
  id: 'june',
  startedAt: DateTime(2025, 6),
  endedAt: DateTime(2025, 6, 7),
  stops: [_stop(penang, 2), _stop(kualaLumpur, 4), _stop(krabi, 2)],
  legs: const [],
  distanceKm: 0,
  countries: const [],
  title: '',
);

List<MapPin> _pinsAt(double zoom) => overviewPins(
  MapCamera(
    crs: const Epsg3857(),
    center: const LatLng(5, 100.5),
    zoom: zoom,
    rotation: 0,
    nonRotatedSize: const Size(400, 800),
  ),
  [_trip],
  JourneyPalette([_trip]),
);

void main() {
  test('zoomed out, a trip folds into one pin at its longest stay', () {
    final pins = _pinsAt(2);
    expect(pins, hasLength(1));
    expect(pins.single.stop.center, kualaLumpur.at);
    expect(pins.single.members, hasLength(3));
  });

  test('zoomed in, each place gets its own photo pin', () {
    final pins = _pinsAt(7);
    expect(pins.map((p) => p.stop.center).toSet(), {
      penang.at,
      kualaLumpur.at,
      krabi.at,
    });
    expect(pins.map((p) => p.stop.coverPhotoId).toSet(), hasLength(3));
  });
}
