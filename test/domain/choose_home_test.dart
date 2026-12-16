import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/entities/located_photo.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/domain/usecases/choose_home.dart';

import '../fakes/fake_repositories.dart';

const _uz = Country(code: 'UZ', name: 'Uzbekistan');
const _tr = Country(code: 'TR', name: 'Turkey');
const _tashkent = GeoPoint(41.31, 69.28);
const _istanbul = GeoPoint(41.01, 28.98);

LibraryScan _scan() {
  final photos = [
    for (var d = 0; d < 30; d++)
      LocatedPhoto(
        id: 'home-$d',
        takenAt: DateTime(2026, 1, 1).add(Duration(days: d * 4)),
        location: _tashkent,
        country: _uz,
      ),
    LocatedPhoto(
      id: 'ist',
      takenAt: DateTime(2026, 7, 1),
      location: _istanbul,
      country: _tr,
    ),
  ];
  return LibraryScan(
    scanned: photos.length,
    total: photos.length,
    photos: photos,
    home: null,
    visits: const [],
    photosWithoutLocation: 0,
    isComplete: true,
  );
}

({
  ChooseHomeUseCase useCase,
  FakePreferencesRepository prefs,
  FakeScanRepository scans,
})
_setup({bool failSave = false}) {
  final prefs = FakePreferencesRepository(failSave: failSave)
    ..stored = const TripPreferences(includeHome: true);
  final scans = FakeScanRepository()..saved = _scan();
  final countries = FakeCountryRepository({
    _tashkent.latitude: _uz,
    _istanbul.latitude: _tr,
  });
  return (
    useCase: ChooseHomeUseCase(prefs, scans, countries),
    prefs: prefs,
    scans: scans,
  );
}

void main() {
  test('home at a point is saved and the scan is re-sorted', () async {
    final s = _setup();

    final result = await s.useCase(const HomeAt(_tashkent));

    expect(
      s.prefs.stored,
      const TripPreferences(includeHome: true, confirmedHome: _tashkent),
    );
    final scan = result.getOrElse((_) => fail('expected a scan'));
    expect(scan.home?.country, _uz);
    expect(scan.home?.photoCount, 30);
    expect(scan.visits.map((v) => v.country), [_tr]);
    expect(s.scans.saved, scan, reason: 'other screens see the new home');
  });

  test('no home: every photo is a visit and the choice is kept', () async {
    final s = _setup();

    final result = await s.useCase(const NoHome());

    expect(s.prefs.stored.homeRejected, isTrue);
    expect(s.prefs.stored.confirmedHome, isNull);
    final scan = result.getOrElse((_) => fail('expected a scan'));
    expect(scan.home, isNull);
    expect(scan.visits.map((v) => v.country), containsAll([_uz, _tr]));
  });

  test('a failed save changes nothing', () async {
    final s = _setup(failSave: true);
    final before = s.scans.saved;

    final result = await s.useCase(const NoHome());

    expect(result.getLeft().toNullable(), isA<CacheFailure>());
    expect(s.scans.saved, before);
  });
}
