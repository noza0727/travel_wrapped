import 'dart:async';
import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';
import 'package:travel_wrapped/domain/entities/photo_access.dart';
import 'package:travel_wrapped/domain/entities/photo_batch.dart';
import 'package:travel_wrapped/domain/entities/story_edits.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/domain/repositories/country_repository.dart';
import 'package:travel_wrapped/domain/repositories/map_details_repository.dart';
import 'package:travel_wrapped/domain/repositories/photo_repository.dart';
import 'package:travel_wrapped/domain/repositories/pin_photo_repository.dart';
import 'package:travel_wrapped/domain/entities/pin_photo_choices.dart';
import 'package:travel_wrapped/domain/repositories/preferences_repository.dart';
import 'package:travel_wrapped/domain/repositories/scan_repository.dart';
import 'package:travel_wrapped/domain/repositories/story_edits_repository.dart';
import 'package:travel_wrapped/domain/repositories/place_name_repository.dart';

/// In-memory [PhotoRepository] for tests.
class FakePhotoRepository implements PhotoRepository {
  FakePhotoRepository({
    this.access = const Right(PhotoAccess.granted),
    this.batches = const [],
  });

  final Either<Failure, PhotoAccess> access;
  final List<Either<Failure, PhotoBatch>> batches;

  @override
  Future<Either<Failure, PhotoAccess>> requestAccess() async => access;

  @override
  Future<Either<Failure, Unit>> openSettings() async => const Right(unit);

  @override
  Stream<Either<Failure, PhotoBatch>> readLibrary() =>
      Stream.fromIterable(batches);

  @override
  Future<Either<Failure, Uint8List>> thumbnail(
    String photoId, {
    bool small = false,
  }) async => Right(Uint8List(0));

  @override
  Future<Either<Failure, Uint8List>> screenPhoto(String photoId) async =>
      Right(Uint8List(0));
}

/// [CountryRepository] that answers from a fixed latitude → country table.
class FakeCountryRepository implements CountryRepository {
  FakeCountryRepository(
    this.byLatitude, {
    this.failure,
    this.borders = const [],
  });

  final Map<double, Country> byLatitude;
  final Failure? failure;
  final List<CountryOutline> borders;

  @override
  Future<Either<Failure, List<CountryOutline>>> outlines() async {
    final f = failure;
    return f != null ? Left(f) : Right(borders);
  }

  @override
  Future<Either<Failure, List<Country?>>> locate(List<GeoPoint> points) async {
    final f = failure;
    if (f != null) return Left(f);
    return Right([for (final p in points) byLatitude[p.latitude]]);
  }
}

/// [MapDetailsRepository] returning [fixed], or [failure].
class FakeMapDetailsRepository implements MapDetailsRepository {
  FakeMapDetailsRepository({this.fixed = MapDetails.empty, this.failure});

  final MapDetails fixed;
  final Failure? failure;

  @override
  Future<Either<Failure, MapDetails>> details() async {
    final f = failure;
    return f != null ? Left(f) : Right(fixed);
  }
}

/// [ScanRepository] that remembers the last saved scan.
class FakeScanRepository implements ScanRepository {
  LibraryScan? saved;

  @override
  Future<Either<Failure, Unit>> save(LibraryScan scan) async {
    saved = scan;
    return const Right(unit);
  }

  @override
  Future<Either<Failure, LibraryScan>> latest() async {
    final s = saved;
    return s == null ? const Left(CacheFailure('none')) : Right(s);
  }
}

/// [PreferencesRepository] kept in memory; can be told to fail saving.
class FakePreferencesRepository implements PreferencesRepository {
  FakePreferencesRepository({this.failSave = false});

  bool failSave;
  TripPreferences stored = const TripPreferences();

  @override
  Future<Either<Failure, TripPreferences>> tripPreferences() async =>
      Right(stored);

  @override
  Future<Either<Failure, Unit>> saveTripPreferences(
    TripPreferences preferences,
  ) async {
    if (failSave) return const Left(CacheFailure('disk full'));
    stored = preferences;
    return const Right(unit);
  }
}

/// [StoryEditsRepository] kept in memory; can be told to fail saving.
class FakeStoryEditsRepository implements StoryEditsRepository {
  FakeStoryEditsRepository({this.failSave = false});

  bool failSave;
  final Map<String, StoryEdits> stored = {};

  @override
  Future<Either<Failure, Map<String, StoryEdits>>> all() async =>
      Right({...stored});

  @override
  Future<Either<Failure, Unit>> save(String code, StoryEdits edits) async {
    if (failSave) return const Left(CacheFailure('disk full'));
    if (edits.isEmpty) {
      stored.remove(code);
    } else {
      stored[code] = edits;
    }
    return const Right(unit);
  }
}

/// Photo source whose screen-sized images arrive only when the test says,
/// like slow iCloud downloads. Previews arrive at once.
class SlowPhotos extends FakePhotoRepository {
  final requested = <String>[];
  final _pending = <String, Completer<Either<Failure, Uint8List>>>{};

  @override
  Future<Either<Failure, Uint8List>> screenPhoto(String photoId) {
    requested.add(photoId);
    return (_pending[photoId] = Completer()).future;
  }

  void arrive(String id) => _pending.remove(id)!.complete(Right(Uint8List(1)));
  void fail(String id) =>
      _pending.remove(id)!.complete(const Left(PhotoLibraryFailure('gone')));
}

/// [PlaceNameRepository] with fixed names; records what it was asked.
class FakePlaceNameRepository implements PlaceNameRepository {
  FakePlaceNameRepository([this.known = const {}]);

  final Map<GeoPoint, String> known;
  final asked = <List<GeoPoint>>[];

  @override
  Future<Either<Failure, Map<GeoPoint, String>>> names(
    List<GeoPoint> points,
  ) async {
    asked.add(points);
    return Right({
      for (final p in points)
        if (known[p] case final String name) p: name,
    });
  }
}

/// Pin photo choices kept in memory.
class FakePinPhotoRepository implements PinPhotoRepository {
  FakePinPhotoRepository([this.saved = PinPhotoChoices.none]);

  PinPhotoChoices saved;

  @override
  Future<Either<Failure, PinPhotoChoices>> choices() async => Right(saved);

  @override
  Future<Either<Failure, Unit>> save(PinPhotoChoices choices) async {
    saved = choices;
    return const Right(unit);
  }
}
