import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/entities/story_edits.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_trips.dart';
import 'package:travel_wrapped/presentation/features/home/bloc/home_cubit.dart';
import 'package:travel_wrapped/presentation/features/home/bloc/home_state.dart';

import '../../fakes/fake_repositories.dart';

CountryVisit _visit(String code, {int days = 3, int photos = 40}) =>
    CountryVisit(
      country: Country(code: code, name: code),
      photoCount: photos,
      dayCount: days,
      firstTakenAt: DateTime(2026),
      lastTakenAt: DateTime(2026),
      coverPhotoId: 'cover-$code',
    );

final _scan = LibraryScan(
  scanned: 100,
  total: 100,
  photos: const [],
  home: null,
  visits: [
    _visit('QA', days: 1, photos: 2),
    _visit('MY', days: 4),
    _visit('ID', days: 9),
    _visit('TH', days: 7),
  ],
  photosWithoutLocation: 0,
  isComplete: true,
);

HomeCubit _cubit({
  LibraryScan? scan,
  TripPreferences preferences = const TripPreferences(),
  FakeStoryEditsRepository? edits,
}) {
  edits ??= FakeStoryEditsRepository();
  final scans = FakeScanRepository()..saved = scan;
  final prefs = FakePreferencesRepository()..stored = preferences;
  return HomeCubit(
    GetTripsUseCase(scans, prefs, edits),
    GetPhotoThumbnailUseCase(FakePhotoRepository()),
  );
}

void main() {
  test('uses the cover the user picked', () async {
    final edits = FakeStoryEditsRepository()
      ..stored['TH'] = const StoryEdits(coverPhotoId: 'mine');
    final cubit = _cubit(scan: _scan, edits: edits);

    await cubit.load();

    final state = cubit.state as HomeLoaded;
    expect(state.trips[1].coverPhotoId, 'mine');
    expect(state.covers.keys, contains('mine'));
    await cubit.close();
  });

  test('shows kept trips, longest first, then loads covers', () async {
    final cubit = _cubit(scan: _scan);

    await cubit.load();

    final state = cubit.state as HomeLoaded;
    expect(state.trips.map((t) => t.country.code), ['ID', 'TH', 'MY']);
    expect(state.covers.keys, ['cover-ID', 'cover-TH', 'cover-MY']);
    await cubit.close();
  });

  test('respects hide and show choices', () async {
    final cubit = _cubit(
      scan: _scan,
      preferences: const TripPreferences(
        countryChoices: {'QA': true, 'TH': false},
      ),
    );

    await cubit.load();

    final state = cubit.state as HomeLoaded;
    expect(state.trips.map((t) => t.country.code), ['ID', 'MY', 'QA']);
    await cubit.close();
  });

  test('no scan yet → error', () async {
    final cubit = _cubit();

    await cubit.load();

    expect(cubit.state, isA<HomeError>());
    await cubit.close();
  });
}
