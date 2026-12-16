import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/domain/usecases/build_journeys.dart';
import 'package:travel_wrapped/domain/usecases/get_country_outlines.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_place_names.dart';
import 'package:travel_wrapped/domain/usecases/get_trips.dart';
import 'package:travel_wrapped/presentation/features/trip_map/bloc/trip_map_cubit.dart';
import 'package:travel_wrapped/presentation/features/trip_map/bloc/trip_map_state.dart';

import '../../fakes/fake_repositories.dart';
import '../../helpers/journey_fixtures.dart';

/// Records which thumbnails were asked for, and at what size.
class _CountingPhotos extends FakePhotoRepository {
  final calls = <(String, bool)>[];

  @override
  Future<Either<Failure, Uint8List>> thumbnail(
    String photoId, {
    bool small = false,
  }) async {
    calls.add((photoId, small));
    return Right(Uint8List(1));
  }
}

CountryVisit _visit(Place place) => CountryVisit(
  country: place.country,
  photoCount: 9,
  dayCount: 3,
  firstTakenAt: DateTime(2025),
  lastTakenAt: DateTime(2025),
  coverPhotoId: 'c',
);

/// Bangkok in March (short, one place), then Penang → Kuala Lumpur → Krabi
/// in June (longer, three places).
FakeScanRepository _scans() {
  final photos = [
    ...stay(bangkok, DateTime(2025, 3, 1), 3),
    shot(tashkent, DateTime(2025, 3, 10)),
    ...stay(penang, DateTime(2025, 6, 1), 2),
    ...stay(kualaLumpur, DateTime(2025, 6, 3), 2),
    ...stay(krabi, DateTime(2025, 6, 5), 2),
  ];
  return FakeScanRepository()
    ..saved = finishedScan(photos)
        .withSummary(home: home, visits: [_visit(bangkok), _visit(penang)]);
}

TripMapCubit _cubit({
  FakeScanRepository? scans,
  _CountingPhotos? photos,
  FakePlaceNameRepository? names,
}) {
  final s = scans ?? _scans();
  final prefs = FakePreferencesRepository();
  return TripMapCubit(
    BuildJourneysUseCase(s, prefs),
    GetTripsUseCase(s, prefs, FakeStoryEditsRepository()),
    GetCountryOutlinesUseCase(FakeCountryRepository(const {})),
    GetPhotoThumbnailUseCase(photos ?? _CountingPhotos()),
    GetPlaceNamesUseCase(names ?? FakePlaceNameRepository(), s),
  );
}

void main() {
  test('load shows journeys newest first and the kept countries', () async {
    final cubit = _cubit();
    await cubit.load();

    final state = cubit.state as TripMapLoaded;
    expect(state.journeys.map((j) => j.title), [
      'Malaysia & Thailand',
      'Thailand',
    ]);
    expect(state.visitedCodes, {'TH', 'MY'});
    expect(state.placeCount, 4);
    expect(state.sort, JourneySort.newest);
    expect(state.selectedId, isNull);
  });

  test('load without a scan is an error', () async {
    final cubit = _cubit(scans: FakeScanRepository());
    await cubit.load();
    expect(cubit.state, isA<TripMapError>());
  });

  test('sortBy reorders the list without reloading', () async {
    final cubit = _cubit();
    await cubit.load();
    final journeys = (cubit.state as TripMapLoaded).journeys;

    cubit.sortBy(JourneySort.oldest);
    expect((cubit.state as TripMapLoaded).sorted, journeys.reversed);
    cubit.sortBy(JourneySort.mostPlaces);
    expect((cubit.state as TripMapLoaded).sorted.first.placeCount, 3);
    cubit.sortBy(JourneySort.longest);
    final sorted = (cubit.state as TripMapLoaded).sorted;
    expect(sorted.first.distanceKm, greaterThan(sorted.last.distanceKm));
  });

  test('loadThumbnails asks once per photo, for small ones', () async {
    final photos = _CountingPhotos();
    final cubit = _cubit(photos: photos);
    await cubit.load();

    await cubit.loadThumbnails({'a', 'b'});
    await cubit.loadThumbnails({'a', 'c'});

    expect(photos.calls, [('a', true), ('b', true), ('c', true)]);
    expect((cubit.state as TripMapLoaded).thumbnails.keys, {'a', 'b', 'c'});
  });

  test('loadPlaceNames adds names and retries ones still missing', () async {
    final names = FakePlaceNameRepository({penang.at: 'George Town'});
    final cubit = _cubit(names: names);
    await cubit.load();

    await cubit.loadPlaceNames({penang.at, krabi.at});
    await cubit.loadPlaceNames({penang.at, krabi.at});

    expect((cubit.state as TripMapLoaded).placeNames, {
      penang.at: 'George Town',
    });
    expect(names.asked, [
      [penang.at, krabi.at],
      [krabi.at],
    ]);
  });
}
