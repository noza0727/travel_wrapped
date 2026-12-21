import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/entities/journey_stop.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/domain/usecases/build_journeys.dart';

import '../helpers/journey_fixtures.dart';

JourneyStop _stop(Place place, int days, int photos) => JourneyStop(
  center: place.at,
  country: place.country,
  firstTakenAt: DateTime(2025, 3),
  lastTakenAt: DateTime(2025, 3, days),
  dayCount: days,
  photoCount: photos,
  coverPhotoId: '${place.country.code}$days',
  photoIds: const [],
);

Journey _journey(List<JourneyStop> stops, DateTime start, DateTime end) =>
    Journey(
      id: 'j',
      startedAt: start,
      endedAt: end,
      stops: stops,
      legs: const [],
      distanceKm: 0,
      countries: const [],
      title: '',
    );

void main() {
  test('places skip layovers unless there is nothing else', () {
    final airport = _stop(bangkokAirport, 1, 2);
    final stay = _stop(krabi, 3, 40);
    final trip = _journey(
      [airport, stay],
      DateTime(2025, 3),
      DateTime(2025, 3, 3),
    );
    expect(trip.places, [stay]);
    expect(trip.placeCount, 1);

    final onlyAirport = _journey(
      [airport],
      DateTime(2025, 3),
      DateTime(2025, 3),
    );
    expect(onlyAirport.places, [airport]);
  });

  test('dayCount counts calendar days, both ends included', () {
    expect(
      _journey(
        const [],
        DateTime(2025, 3, 1, 23),
        DateTime(2025, 3, 2, 1),
      ).dayCount,
      2,
    );
    expect(
      _journey(
        const [],
        DateTime(2025, 3, 1, 8),
        DateTime(2025, 3, 20, 9),
      ).dayCount,
      20,
    );
    // Clocks change on Mar 30 in much of Europe; days still count whole.
    expect(
      _journey(const [], DateTime(2025, 3, 29), DateTime(2025, 4, 2)).dayCount,
      5,
    );
  });

  test('a stop keeps the IDs of all its photos, oldest first', () {
    final photos = stay(krabi, DateTime(2025, 3, 5), 2);
    final journeys = BuildJourneysUseCase.build(
      photos,
      null,
      const TripPreferences(),
    );
    final stop = journeys.single.stops.single;
    expect(stop.photoIds, [for (final p in photos) p.id]);
    expect(stop.photoIds, hasLength(stop.photoCount));
  });
}
