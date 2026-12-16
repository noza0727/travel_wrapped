import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/library_photo.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/entities/photo_batch.dart';
import 'package:travel_wrapped/domain/usecases/scan_photo_library.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

import '../fakes/fake_repositories.dart';

const _thailand = Country(code: 'TH', name: 'Thailand');
const _indonesia = Country(code: 'ID', name: 'Indonesia');

LibraryPhoto _photo(String id, int day, {double? lat}) => LibraryPhoto(
  id: id,
  takenAt: DateTime(2026, 3, day),
  location: lat == null ? null : GeoPoint(lat, 0),
);

void main() {
  final countries = FakeCountryRepository({1: _thailand, 2: _indonesia});

  test('groups photos by country and saves the finished scan', () async {
    final scans = FakeScanRepository();
    final useCase = ScanPhotoLibraryUseCase(
      FakePhotoRepository(
        batches: [
          Right(
            PhotoBatch(
              photos: [_photo('a', 5, lat: 1), _photo('b', 2, lat: 1)],
              scanned: 2,
              total: 4,
            ),
          ),
          Right(
            PhotoBatch(
              photos: [_photo('c', 12, lat: 2), _photo('d', 9)],
              scanned: 4,
              total: 4,
            ),
          ),
        ],
      ),
      countries,
      scans,
      FakePreferencesRepository(),
    );

    final results = await useCase(const NoParams()).toList();
    final scans_ = [for (final r in results) r.getOrElse((_) => fail('$r'))];

    expect(scans_.map((s) => s.scanned), [2, 4, 4]);
    expect(scans_.first.visits.map((v) => v.country), [_thailand]);

    final done = scans_.last;
    expect(done.isComplete, isTrue);
    expect(done.visits.map((v) => v.country), [_thailand, _indonesia]);
    expect(done.photosWithoutLocation, 1);

    final thailand = done.visits.first;
    expect(thailand.photoCount, 2);
    expect(thailand.firstTakenAt, DateTime(2026, 3, 2));
    expect(thailand.lastTakenAt, DateTime(2026, 3, 5));
    expect(thailand.coverPhotoId, 'a');

    expect(scans.saved, done);
  });

  test('a photo-library failure stops the scan', () async {
    final useCase = ScanPhotoLibraryUseCase(
      FakePhotoRepository(batches: [const Left(PhotoLibraryFailure('nope'))]),
      countries,
      FakeScanRepository(),
      FakePreferencesRepository(),
    );

    final results = await useCase(const NoParams()).toList();

    expect(results, [
      const Left<Failure, LibraryScan>(PhotoLibraryFailure('nope')),
    ]);
  });

  test('a border-lookup failure stops the scan', () async {
    final useCase = ScanPhotoLibraryUseCase(
      FakePhotoRepository(
        batches: [
          Right(
            PhotoBatch(photos: [_photo('a', 1, lat: 1)], scanned: 1, total: 1),
          ),
        ],
      ),
      FakeCountryRepository({}, failure: const GeoDataFailure('broken')),
      FakeScanRepository(),
      FakePreferencesRepository(),
    );

    final results = await useCase(const NoParams()).toList();

    expect(results.single.isLeft(), isTrue);
  });
}
