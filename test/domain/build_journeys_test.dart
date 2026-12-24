import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/home_area.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/entities/journey_leg.dart';
import 'package:travel_wrapped/domain/entities/located_photo.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/domain/usecases/build_journeys.dart';
import 'package:travel_wrapped/domain/usecases/trip_analysis.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

import '../fakes/fake_repositories.dart';
import '../helpers/journey_fixtures.dart';

List<Journey> _build(
  List<LocatedPhoto> photos, {
  HomeArea? at = home,
  TripPreferences preferences = const TripPreferences(),
}) => BuildJourneysUseCase.build(photos, at, preferences);

/// Countries of each journey, oldest journey first.
List<List<String>> _routes(List<Journey> journeys) => [
  for (final j in journeys.reversed) [for (final s in j.stops) s.country.code],
];

void main() {
  group('splitting into journeys', () {
    test('a home photo between two trips makes two journeys', () {
      final journeys = _build([
        ...stay(bangkok, DateTime(2025, 3, 1), 3),
        shot(tashkent, DateTime(2025, 3, 5)),
        ...stay(seoul, DateTime(2025, 3, 7), 3),
      ]);
      expect(_routes(journeys), [
        ['TH'],
        ['KR'],
      ]);
      expect(journeys.first.title, 'South Korea', reason: 'newest first');
    });

    test('12 days and ~200 km apart without home photos: two journeys', () {
      final journeys = _build([
        ...stay(samarkand, DateTime(2025, 4, 1), 2),
        ...stay(bukhara, DateTime(2025, 4, 14), 2),
      ]);
      expect(journeys, hasLength(2));
    });

    test('8 days apart: one journey, even far away', () {
      final journeys = _build([
        ...stay(bangkok, DateTime(2025, 3, 1), 2),
        ...stay(krabi, DateTime(2025, 3, 10), 2),
      ]);
      expect(_routes(journeys), [
        ['TH', 'TH'],
      ]);
    });

    test('a 20-day quiet gap in one area stays one journey; 35 days '
        'splits', () {
      final quiet = _build([
        ...stay(seoul, DateTime(2025, 5, 1), 3),
        ...stay(seoul, DateTime(2025, 5, 23), 3),
      ]);
      final long = _build([
        ...stay(seoul, DateTime(2025, 5, 1), 3),
        ...stay(seoul, DateTime(2025, 6, 7), 3),
      ]);
      expect(quiet, hasLength(1));
      expect(long, hasLength(2));
    });

    test('with no home, only the gap rules split journeys', () {
      final journeys = _build(at: null, [
        ...stay(tashkent, DateTime(2025, 3, 1), 2),
        ...stay(bangkok, DateTime(2025, 3, 4), 3),
        ...stay(seoul, DateTime(2025, 4, 20), 3),
      ]);
      expect(_routes(journeys), [
        ['UZ', 'TH'],
        ['KR'],
      ]);
      expect(
        journeys.expand((j) => j.legs).where((l) => l.isDeparture),
        isEmpty,
      );
    });
  });

  group('outings near home', () {
    // ~90 km from home (a day at the mountains or the lake).
    const Place nearby = (at: GeoPoint(42.1, 69.3), country: uz);

    test('a weekend near home is an outing, not a journey', () {
      final journeys = _build([
        ...stay(tashkent, DateTime(2025, 3, 1), 3),
        ...stay(nearby, DateTime(2025, 3, 8), 2, perDay: 10),
        ...stay(tashkent, DateTime(2025, 3, 10), 3),
      ]);

      expect(journeys, isEmpty);
    });

    test('a longer stay near home is still a journey', () {
      final journeys = _build([
        ...stay(nearby, DateTime(2025, 3, 8), 5),
        ...stay(tashkent, DateTime(2025, 3, 20), 3),
      ]);

      expect(journeys, hasLength(1));
    });

    test('a day trip far from home is still a journey', () {
      final journeys = _build([
        ...stay(samarkand, DateTime(2025, 3, 8), 1, perDay: 10),
        ...stay(tashkent, DateTime(2025, 3, 10), 3),
      ]);

      expect(journeys, hasLength(1));
    });

    test('a day over a nearby border is still a journey', () {
      // Shymkent, Kazakhstan: ~120 km from home, but another country.
      const Place shymkent = (
        at: GeoPoint(42.32, 69.59),
        country: Country(code: 'KZ', name: 'Kazakhstan'),
      );
      final journeys = _build([
        ...stay(shymkent, DateTime(2025, 3, 8), 1, perDay: 10),
        ...stay(tashkent, DateTime(2025, 3, 10), 3),
      ]);

      expect(journeys, hasLength(1));
      expect(journeys.single.countries.map((c) => c.code), ['KZ']);
    });

    test('without a home there are no outings', () {
      final journeys = _build([
        ...stay(nearby, DateTime(2025, 3, 8), 2, perDay: 10),
      ], at: null);

      expect(journeys, hasLength(1));
    });
  });

  group('lived-in places', () {
    test('a city lived in for 6+ months ends journeys and is never a '
        'stop', () {
      final journeys = _build([
        ...stay(moscow, DateTime(2023, 1, 1), 32, perDay: 1, everyDays: 6),
        ...stay(tbilisi, DateTime(2024, 5, 1), 3),
        shot(moscow, DateTime(2024, 5, 5)),
        ...stay(yerevan, DateTime(2024, 5, 7), 3),
      ]);
      expect(_routes(journeys), [
        ['GE'],
        ['AM'],
      ]);
    });

    test('12 days over two summers is a normal stop', () {
      final journeys = _build([
        ...stay(issykKul, DateTime(2024, 7, 1), 6),
        ...stay(issykKul, DateTime(2025, 7, 1), 6),
      ]);
      expect(_routes(journeys), [
        ['KG'],
        ['KG'],
      ]);
      expect(journeys.first.stops.single.dayCount, 6);
    });
  });

  group('stops', () {
    test('five days across Bangkok are one stop', () {
      final journeys = _build([
        for (final (i, area) in bangkokAreas.indexed)
          ...stay(area, DateTime(2025, 3, 1 + i), 1),
      ]);
      final stop = journeys.single.stops.single;
      expect(stop.dayCount, 5);
      expect(stop.photoCount, 15);
    });

    test('Ubud then Canggu (~20 km) are two stops', () {
      final journeys = _build([
        ...stay(ubud, DateTime(2025, 6, 1), 3),
        ...stay(canggu, DateTime(2025, 6, 4), 3),
      ]);
      expect(journeys.single.stops, hasLength(2));
      expect(journeys.single.title, 'Indonesia');
    });

    test('Krabi then Penang are two stops', () {
      final journeys = _build([
        ...stay(krabi, DateTime(2025, 3, 1), 3),
        ...stay(penang, DateTime(2025, 3, 4), 3),
      ]);
      expect(_routes(journeys), [
        ['TH', 'MY'],
      ]);
    });

    test('a travel day is split: Bangkok morning ends Bangkok, Krabi '
        'evening starts Krabi', () {
      final journeys = _build([
        ...stay(bangkok, DateTime(2025, 3, 1), 2),
        shot(bangkok, DateTime(2025, 3, 3, 8)),
        shot(bangkok, DateTime(2025, 3, 3, 9)),
        shot(krabi, DateTime(2025, 3, 3, 18)),
        shot(krabi, DateTime(2025, 3, 3, 19)),
        ...stay(krabi, DateTime(2025, 3, 4), 2),
      ]);
      final [bkk, kbv] = journeys.single.stops;
      expect(bkk.dayCount, 3);
      expect(bkk.lastTakenAt, DateTime(2025, 3, 3, 9));
      expect(kbv.dayCount, 3);
      expect(kbv.firstTakenAt, DateTime(2025, 3, 3, 18));
    });

    test('an airport photo on the way out is not a stop', () {
      final journeys = _build([
        ...stay(bangkok, DateTime(2025, 3, 1), 3),
        shot(bangkokAirport, DateTime(2025, 3, 3, 21)),
      ]);
      expect(journeys.single.stops.single.photoCount, 10);
    });

    test('the cover is the first photo of the busiest day', () {
      final busy = stay(seoul, DateTime(2025, 5, 2), 1, perDay: 3);
      final journeys = _build([
        ...stay(seoul, DateTime(2025, 5, 1), 1, perDay: 1),
        ...busy,
      ]);
      expect(journeys.single.stops.single.coverPhotoId, busy.first.id);
    });
  });

  group('legs', () {
    final journey = _build([
      ...stay(bangkok, DateTime(2025, 3, 1), 3),
      ...stay(penang, DateTime(2025, 3, 4), 3),
      ...stay(kualaLumpur, DateTime(2025, 3, 7), 3),
    ]).single;

    test('the departure leg starts at home; there is no leg back', () {
      expect(journey.legs, hasLength(3));
      expect(journey.legs.first.isDeparture, isTrue);
      expect(journey.legs.first.from, home.center);
      expect(
        journey.legs.skip(1).map((l) => l.isDeparture),
        everyElement(false),
      );
      expect(journey.legs.last.to, journey.stops.last.center);
    });

    test('Tashkent → Bangkok is a flight, Penang → Kuala Lumpur is road', () {
      expect(journey.legs.first.kind, LegKind.flight);
      expect(journey.legs.last.kind, LegKind.road);
    });

    test('distanceKm is the sum of the legs, without the way back', () {
      final sum = journey.legs.fold(0.0, (s, l) => s + l.distanceKm);
      expect(journey.distanceKm, closeTo(sum, 0.001));
      final back = TripAnalysis.distanceKm(
        journey.stops.last.center,
        home.center,
      );
      expect(journey.distanceKm, lessThan(sum + back));
    });

    test('with no home there is no departure leg', () {
      final journeys = _build(at: null, [
        ...stay(bangkok, DateTime(2025, 3, 1), 3),
        ...stay(penang, DateTime(2025, 3, 4), 3),
      ]);
      expect(journeys.single.legs.single.isDeparture, isFalse);
    });
  });

  group('preferences', () {
    test('a hidden country removes its stops; an empty journey is '
        'dropped', () {
      final journeys = _build(
        preferences: const TripPreferences(countryChoices: {'TH': false}),
        [
          ...stay(bangkok, DateTime(2025, 3, 1), 3),
          ...stay(penang, DateTime(2025, 3, 4), 3),
          shot(tashkent, DateTime(2025, 3, 8)),
          ...stay(krabi, DateTime(2025, 4, 1), 3),
        ],
      );
      expect(_routes(journeys), [
        ['MY'],
      ]);
      expect(journeys.single.legs.first.to, penang.at);
    });

    test('layover stops stay on the route but not in the countries', () {
      final journeys = _build([
        shot(seoul, DateTime(2025, 3, 1, 6)),
        ...stay(bangkok, DateTime(2025, 3, 2), 3),
      ]);
      expect(journeys.single.stops, hasLength(2));
      expect(journeys.single.countries, [th]);
    });
  });

  group('titles', () {
    test('1, 2, 3 and 4+ countries', () {
      expect(Journey.titleFor(const [th]), 'Thailand');
      expect(Journey.titleFor(const [ge, am]), 'Georgia & Armenia');
      expect(
        Journey.titleFor(const [th, my, id]),
        'Thailand, Malaysia & Indonesia',
      );
      expect(
        Journey.titleFor(const <Country>[th, my, id, kr]),
        'Thailand, Malaysia and more',
      );
    });
  });

  test('the use case reads the scan home and the stored preferences', () async {
    final photos = [
      ...stay(seoul, DateTime(2025, 5, 1), 2),
      ...stay(penang, DateTime(2025, 5, 3), 2),
    ];
    final scans = FakeScanRepository()..saved = finishedScan(photos);
    final preferences = FakePreferencesRepository()
      ..stored = const TripPreferences(countryChoices: {'KR': false});

    final result = await BuildJourneysUseCase(scans, preferences)(
      const NoParams(),
    );

    final journey = result.getOrElse((_) => []).single;
    expect(journey.countries, [my]);
    expect(journey.legs.single.isDeparture, isTrue);
  });

  test('the use case passes a missing scan on as a failure', () async {
    final result = await BuildJourneysUseCase(
      FakeScanRepository(),
      FakePreferencesRepository(),
    )(const NoParams());
    expect(result.isLeft(), isTrue);
  });
}
