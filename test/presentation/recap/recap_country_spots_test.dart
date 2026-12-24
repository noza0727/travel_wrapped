import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/presentation/features/recap/bloc/recap_country_spots.dart';

const _country = Country(code: 'XX', name: 'Two Islands');

/// A square ring from [lon], [lat] to [lon] + [side], [lat] + [side].
Float64List _square(double lon, double lat, double side) =>
    Float64List.fromList([
      lon, lat, lon + side, lat, lon + side, lat + side, lon, lat + side, //
    ]);

/// A big island at 0–10° and a small one at 20–22°.
final _outline = CountryOutline(
  country: _country,
  box: Float64List.fromList([0, 0, 22, 22]),
  polygons: [
    [_square(0, 0, 10)],
    [_square(20, 20, 2)],
  ],
);

/// The map's name spot, on the big island.
const _label = MapLabel(
  name: 'Two Islands',
  point: GeoPoint(5, 5),
  minZoom: 2,
  kind: MapLabelKind.country,
  countryCode: 'XX',
);

TravelRecap _visited(GeoPoint place) => TravelRecap(
  dayCount: 1,
  tripCount: 1,
  photoCount: 1,
  distanceKm: 0,
  flightCount: 0,
  roadCount: 0,
  countries: const [_country],
  cities: [
    RecapCity(
      name: 'Town',
      country: _country,
      dayCount: 1,
      photoCount: 1,
      photoId: 'p',
      location: place,
    ),
  ],
  featuredCities: const [],
  favorite: null,
  biggestTrip: null,
  busiestDay: null,
  hourCounts: const [],
  highlightPhotoIds: const [],
  wallPhotoIds: const [],
  firstYear: 2025,
);

void main() {
  Map<String, GeoPoint> spots(GeoPoint place) =>
      RecapCountrySpots.of(_visited(place), [_outline], const [_label]);

  test('keeps the map spot when the user was on that part', () {
    expect(spots(const GeoPoint(2, 3)), {'XX': const GeoPoint(5, 5)});
  });

  test('moves to the part the user was on (Penang, not Borneo)', () {
    expect(spots(const GeoPoint(20.5, 21)), {'XX': const GeoPoint(21, 21)});
  });

  test('countries without a name spot get no tag', () {
    expect(
      RecapCountrySpots.of(_visited(const GeoPoint(2, 3)), [_outline], []),
      isEmpty,
    );
  });
}
