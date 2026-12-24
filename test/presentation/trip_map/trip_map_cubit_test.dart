import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/domain/entities/pin_photo_choices.dart';
import 'package:travel_wrapped/domain/usecases/build_journeys.dart';
import 'package:travel_wrapped/domain/usecases/get_country_outlines.dart';
import 'package:travel_wrapped/domain/usecases/get_latest_scan.dart';
import 'package:travel_wrapped/domain/usecases/get_map_details.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_pin_photos.dart';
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

/// Photos that load when told to: [slow] ones wait for [release], and
/// [broken] ones fail.
class _SlowPhotos extends _CountingPhotos {
  _SlowPhotos({this.slow = const {}, this.broken = const {}});

  final Set<String> slow, broken;
  final release = Completer<void>();

  @override
  Future<Either<Failure, Uint8List>> thumbnail(
    String photoId, {
    bool small = false,
  }) async {
    calls.add((photoId, small));
    if (slow.contains(photoId)) await release.future;
    if (broken.contains(photoId)) {
      return const Left(PhotoLibraryFailure('offline'));
    }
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
  FakeMapDetailsRepository? details,
  FakePinPhotoRepository? pins,
}) {
  final s = scans ?? _scans();
  final prefs = FakePreferencesRepository();
  return TripMapCubit(
    BuildJourneysUseCase(s, prefs),
    GetTripsUseCase(s, prefs, FakeStoryEditsRepository()),
    GetCountryOutlinesUseCase(FakeCountryRepository(const {})),
    GetMapDetailsUseCase(details ?? FakeMapDetailsRepository()),
    GetPhotoThumbnailUseCase(photos ?? _CountingPhotos()),
    GetPlaceNamesUseCase(names ?? FakePlaceNameRepository(), s),
    GetPinPhotosUseCase(pins ?? FakePinPhotoRepository()),
    GetLatestScanUseCase(s),
  );
}

void main() {
  test('home comes from the saved home, even with no trips', () async {
    final withTrips = _cubit();
    final onlyOutings = _cubit(
      scans: FakeScanRepository()
        ..saved = finishedScan([...stay(tashkent, DateTime(2025, 3, 1), 3)])
            .withSummary(home: home, visits: const []),
    );

    await (withTrips.load(), onlyOutings.load()).wait;

    expect((withTrips.state as TripMapLoaded).home, home.center);
    final empty = onlyOutings.state as TripMapLoaded;
    expect(empty.journeys, isEmpty);
    expect(empty.home, home.center);
  });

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

  test('a chosen photo shows on the pin of the place that has it', () async {
    final scans = _scans();
    final cubit = _cubit(scans: scans);
    await cubit.load();
    final stop = (cubit.state as TripMapLoaded).journeys.first.stops.first;
    final other = stop.photoIds.last;

    final pins = FakePinPhotoRepository(PinPhotoChoices([other]));
    final chosen = _cubit(scans: scans, pins: pins);
    await chosen.load();
    final first = (chosen.state as TripMapLoaded).journeys.first.stops.first;
    expect(first.pinPhotoId, other);
    expect(first.coverPhotoId, stop.coverPhotoId);
  });

  test('refreshPinPhotos shows a new choice and keeps the focus', () async {
    final pins = FakePinPhotoRepository();
    final cubit = _cubit(pins: pins);
    await cubit.load();
    final journey = (cubit.state as TripMapLoaded).journeys.first;
    cubit.select(journey.id);
    final stop = journey.stops.first;

    pins.saved = PinPhotoChoices([stop.photoIds.last]);
    await cubit.refreshPinPhotos();

    final state = cubit.state as TripMapLoaded;
    expect(state.selectedId, journey.id);
    expect(state.journeys.first.stops.first.pinPhotoId, stop.photoIds.last);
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

  test('a slow photo does not hold back the others', () async {
    final photos = _SlowPhotos(slow: {'slow'});
    final cubit = _cubit(photos: photos);
    await cubit.load();

    final loading = cubit.loadThumbnails({'fast', 'slow'});
    await Future<void>.delayed(Duration.zero);
    await Future<void>.delayed(Duration.zero);
    expect((cubit.state as TripMapLoaded).thumbnails.keys, {'fast'});

    photos.release.complete();
    await loading;
    expect((cubit.state as TripMapLoaded).thumbnails.keys, {'fast', 'slow'});
  });

  test('a photo that failed is not asked for again right away', () async {
    final photos = _SlowPhotos(broken: {'x'});
    final cubit = _cubit(photos: photos);
    await cubit.load();

    await cubit.loadThumbnails({'x'});
    await cubit.loadThumbnails({'x'});

    expect(photos.calls, [('x', true)]);
    expect((cubit.state as TripMapLoaded).thumbnails, isEmpty);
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

  test('select focuses a trip and loads its places; null goes back', () async {
    final photos = _CountingPhotos();
    final names = FakePlaceNameRepository();
    final cubit = _cubit(photos: photos, names: names);
    await cubit.load();
    final june = (cubit.state as TripMapLoaded).journeys.first;

    cubit.select(june.id);
    await pumpEventQueue();

    final state = cubit.state as TripMapLoaded;
    expect(state.selected, june);
    expect(photos.calls.map((c) => c.$1), [
      for (final p in june.places) p.coverPhotoId,
    ]);
    expect(names.asked.single, [for (final p in june.places) p.center]);

    cubit.select(null);
    expect((cubit.state as TripMapLoaded).selected, isNull);
  });

  test('selectPlace highlights a place; a new trip clears it', () async {
    final cubit = _cubit();
    await cubit.load();
    final journeys = (cubit.state as TripMapLoaded).journeys;

    cubit.selectPlace(1);
    expect((cubit.state as TripMapLoaded).placeIndex, isNull);

    cubit
      ..select(journeys.first.id)
      ..selectPlace(1);
    expect((cubit.state as TripMapLoaded).place, journeys.first.places[1]);

    cubit.select(journeys.last.id);
    expect((cubit.state as TripMapLoaded).place, isNull);
  });
}
