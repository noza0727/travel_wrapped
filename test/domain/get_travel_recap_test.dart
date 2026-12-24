import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/entities/located_photo.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/domain/usecases/build_journeys.dart';
import 'package:travel_wrapped/domain/usecases/get_latest_scan.dart';
import 'package:travel_wrapped/domain/usecases/get_pin_photos.dart';
import 'package:travel_wrapped/domain/usecases/get_place_names.dart';
import 'package:travel_wrapped/domain/usecases/get_travel_recap.dart';
import 'package:travel_wrapped/domain/usecases/recap_builder.dart';
import 'package:travel_wrapped/domain/usecases/trip_analysis.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

import '../fakes/fake_repositories.dart';
import '../helpers/journey_fixtures.dart';

/// Bangkok in March (3 days); home; then Krabi (4 days), Bangkok again
/// (2 days) and Penang (1 day, 9 photos) in June; home again.
final _photos = [
  ...stay(tashkent, DateTime(2025, 2, 1), 5),
  ...stay(bangkok, DateTime(2025, 3, 1), 3),
  ...stay(tashkent, DateTime(2025, 4, 1), 5),
  ...stay(krabi, DateTime(2025, 6, 1), 4),
  ...stay(bangkok, DateTime(2025, 6, 5), 2),
  ...stay(penang, DateTime(2025, 6, 7), 1, perDay: 9),
  ...stay(tashkent, DateTime(2025, 7, 1), 5),
];

List<Journey> _journeys() =>
    BuildJourneysUseCase.build(_photos, home, const TripPreferences());

/// City names for every stop, by the fixture place it is closest to.
Map<GeoPoint, String> _names(List<Journey> journeys) => {
  for (final j in journeys)
    for (final s in j.stops)
      s.center: switch (s.country.code) {
        'MY' => 'Penang',
        _ when TripAnalysis.distanceKm(s.center, bangkok.at) < 50 => 'Bangkok',
        _ => 'Krabi',
      },
};

TravelRecap _recap({bool named = true}) {
  final journeys = _journeys();
  return RecapBuilder.build(
    journeys,
    _photos,
    named ? _names(journeys) : const {},
  );
}

void main() {
  group('RecapBuilder', () {
    test('adds up trips only, never home', () {
      final recap = _recap();

      expect(recap.tripCount, 2);
      expect(recap.dayCount, 3 + 7);
      expect(recap.photoCount, (3 + 4 + 2) * 3 + 9);
      expect(recap.firstYear, 2025);
      expect(recap.countries.map((c) => c.code), ['TH', 'MY']);
      expect(
        recap.cities.map((c) => c.country.code),
        isNot(contains(home.country.code)),
      );
    });

    test('the way there from home counts, home itself never does', () {
      final recap = _recap();
      final legs = [for (final j in _journeys()) ...j.legs];

      // March: Tashkent → Bangkok. June: Tashkent → Krabi → Bangkok →
      // Penang. No way back home: the app can't see it.
      expect(legs, hasLength(1 + 3));
      expect(legs.where((l) => l.isDeparture), hasLength(2));
      expect(recap.distanceKm, legs.fold(0.0, (n, l) => n + l.distanceKm));
      expect(recap.flightCount + recap.roadCount, 4);
    });

    test('a city visited on two trips counts once, days added up', () {
      final recap = _recap();

      expect(recap.cities.map((c) => c.name), ['Bangkok', 'Krabi', 'Penang']);
      expect(recap.favorite?.name, 'Bangkok');
      expect(recap.favorite?.dayCount, 5);
    });

    test('each city sits where its biggest visit was, for the globe', () {
      final city = _recap().cities[1];

      expect(city.name, 'Krabi');
      expect(TripAnalysis.distanceKm(city.location, krabi.at), lessThan(5));
    });

    test('featured cities take turns between countries', () {
      final recap = _recap();

      expect(recap.featuredCities.map((c) => c.name), [
        'Bangkok',
        'Penang',
        'Krabi',
      ]);
    });

    test('without names, nearby visits are one place, shown by country', () {
      final recap = _recap(named: false);

      // Bangkok twice (March and June) is one place; Krabi and Penang
      // are far from it and from each other.
      expect(recap.cities.map((c) => c.name), [
        'Thailand',
        'Thailand',
        'Malaysia',
      ]);
      expect(recap.favorite?.dayCount, 3 + 2);
    });

    test('a visit without a name joins the named city it is in', () {
      // June: ~5 km from the March spot, and no name came back for it.
      const Place bangkokNorth = (at: GeoPoint(13.79, 100.52), country: th);
      final photos = [
        ...stay(bangkok, DateTime(2025, 3, 1), 3),
        ...stay(tashkent, DateTime(2025, 4, 1), 5),
        ...stay(bangkokNorth, DateTime(2025, 6, 1), 2),
        ...stay(tashkent, DateTime(2025, 7, 1), 5),
      ];
      final journeys = BuildJourneysUseCase.build(
        photos,
        home,
        const TripPreferences(),
      );
      final march = journeys.last.stops.single.center;

      final recap = RecapBuilder.build(journeys, photos, {march: 'Bangkok'});

      expect(recap.cities.map((c) => c.name), ['Bangkok']);
      expect(recap.cities.single.dayCount, 3 + 2);
    });

    test('same name in two countries is two cities (Valencia, Valencia)', () {
      final journeys = _journeys();
      final recap = RecapBuilder.build(journeys, _photos, {
        for (final j in journeys)
          for (final s in j.stops) s.center: 'Valencia',
      });

      expect(recap.cities.map((c) => (c.name, c.country.code)), [
        ('Valencia', 'TH'),
        ('Valencia', 'MY'),
      ]);
    });

    test('the biggest trip never starts at home', () {
      final trip = _recap().biggestTrip!;

      expect(trip.journey.dayCount, 7);
      expect(trip.journey.legs.where((l) => l.isDeparture), isEmpty);
      expect(
        trip.journey.distanceKm,
        trip.journey.legs.fold(0.0, (n, l) => n + l.distanceKm),
        reason: 'the km chip matches the route drawn',
      );
      expect(trip.placeNames, ['Krabi', 'Bangkok', 'Penang']);
    });

    test('the busiest day is the one with the most photos', () {
      final day = _recap().busiestDay!;

      expect(day.date, DateTime(2025, 6, 7));
      expect(day.photoCount, 9);
      expect(day.place, 'Penang');
      expect(day.photoIds, hasLength(RecapBuilder.maxDayPhotos));
    });

    test('the busiest day is counted in the time where it happened', () {
      // Tokyo (+9h20 by the sun): 23:00 UTC to 11:00 UTC next day is
      // 8:20 am to 8:20 pm on one local day, whatever the phone's zone.
      const tokyo = GeoPoint(35.68, 139.76);
      const jp = Country(code: 'JP', name: 'Japan');
      final photos = [
        for (var i = 0; i < 13; i++)
          LocatedPhoto(
            id: 't$i',
            takenAt: DateTime.utc(2025, 5, 1, 23).add(Duration(hours: i)),
            location: tokyo,
            country: jp,
          ),
      ];
      final journeys = BuildJourneysUseCase.build(
        photos,
        home,
        const TripPreferences(),
      );

      final day = RecapBuilder.build(journeys, photos, const {}).busiestDay!;

      expect(day.date, DateTime(2025, 5, 2));
      expect(day.photoCount, 13);
    });

    test('photo hours follow the sun where they were taken', () {
      // 10:00 UTC at longitude 150° is 8 pm local sun time.
      final night = [
        for (var i = 0; i < 5; i++)
          LocatedPhoto(
            id: 'n$i',
            takenAt: DateTime.utc(2025, 6, 1 + i, 10),
            location: const GeoPoint(-33.9, 150.0),
            country: penang.country,
          ),
      ];
      final journeys = BuildJourneysUseCase.build(
        night,
        null,
        const TripPreferences(),
      );

      final recap = RecapBuilder.build(journeys, night, const {});

      expect(recap.peakHour, 20);
      expect(recap.personality, PhotoPersonality.nightOwl);
    });

    test('no trips gives an empty recap', () {
      final recap = RecapBuilder.build(const [], const [], const {});

      expect(recap.isEmpty, isTrue);
      expect(recap.favorite, isNull);
    });
  });

  test('never asks the geocoder about home', () async {
    final scans = FakeScanRepository()..saved = finishedScan(_photos);
    final names = FakePlaceNameRepository();
    final useCase = GetTravelRecapUseCase(
      BuildJourneysUseCase(scans, FakePreferencesRepository()),
      GetLatestScanUseCase(scans),
      GetPinPhotosUseCase(FakePinPhotoRepository()),
      GetPlaceNamesUseCase(names, scans),
    );

    final recap = (await useCase(const NoParams())).getOrElse((_) => throw 0);

    expect(recap.dayCount, 10);
    expect(recap.busiestDay?.photoCount, 9);
    final asked = names.asked.expand((p) => p);
    expect(asked, isNotEmpty);
    for (final point in asked) {
      expect(TripAnalysis.distanceKm(point, home.center), greaterThan(100));
    }
  });
}
