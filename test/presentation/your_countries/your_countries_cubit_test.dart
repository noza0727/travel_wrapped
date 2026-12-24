import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/presentation/common/app_notice.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/home_area.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/domain/usecases/choose_home.dart';
import 'package:travel_wrapped/domain/usecases/get_country_outlines.dart';
import 'package:travel_wrapped/domain/usecases/get_latest_scan.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_trip_preferences.dart';
import 'package:travel_wrapped/domain/usecases/save_trip_preferences.dart';
import 'package:travel_wrapped/presentation/features/your_countries/bloc/your_countries_cubit.dart';
import 'package:travel_wrapped/presentation/features/your_countries/bloc/your_countries_state.dart';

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
  home: const HomeArea(
    center: GeoPoint(41.3, 69.3),
    country: Country(code: 'UZ', name: 'Uzbekistan'),
    photoCount: 60,
    coverPhotoId: 'home',
  ),
  visits: [_visit('QA', days: 1, photos: 2), _visit('TR', days: 6)],
  photosWithoutLocation: 0,
  isComplete: true,
);

Future<(YourCountriesCubit, FakePreferencesRepository)> _loaded({
  bool failSave = false,
}) async {
  final scans = FakeScanRepository()..saved = _scan;
  final prefs = FakePreferencesRepository(failSave: failSave);
  final photos = FakePhotoRepository();
  final cubit = YourCountriesCubit(
    GetLatestScanUseCase(scans),
    GetTripPreferencesUseCase(prefs),
    SaveTripPreferencesUseCase(prefs),
    GetPhotoThumbnailUseCase(photos),
    ChooseHomeUseCase(
      prefs,
      scans,
      FakeCountryRepository({
        41.3: const Country(code: 'UZ', name: 'Uzbekistan'),
      }),
    ),
    GetCountryOutlinesUseCase(FakeCountryRepository(const {})),
  );
  await cubit.load();
  return (cubit, prefs);
}

void main() {
  test('loads home and visits, longest stay first, layover hidden', () async {
    final (cubit, _) = await _loaded();
    final state = cubit.state as YourCountriesLoaded;

    expect(state.home?.country.code, 'UZ');
    expect(state.visits.map((v) => v.country.code), ['TR', 'QA']);
    expect(state.preferences.includeHome, isFalse);
    expect(state.preferences.includes(state.visits.last), isFalse);
    expect(state.thumbnails.keys, containsAll(['home', 'cover-TR']));
    await cubit.close();
  });

  test('toggles are saved', () async {
    final (cubit, prefs) = await _loaded();

    await cubit.toggleHome();
    await cubit.toggleCountry(_visit('QA', days: 1, photos: 2));

    expect(
      prefs.stored,
      const TripPreferences(includeHome: true, countryChoices: {'QA': true}),
    );
    await cubit.close();
  });

  test('a failed save reverts the toggle and shows a notice', () async {
    final (cubit, _) = await _loaded(failSave: true);

    await cubit.toggleHome();

    final state = cubit.state as YourCountriesLoaded;
    expect(state.preferences.includeHome, isFalse);
    expect(state.notice, AppNotice.saveFailed);
    await cubit.close();
  });

  test('"Yes, that\'s home" remembers the detected home', () async {
    final (cubit, prefs) = await _loaded();

    await cubit.confirmHome();

    final state = cubit.state as YourCountriesLoaded;
    expect(prefs.stored.confirmedHome, const GeoPoint(41.3, 69.3));
    expect(state.preferences.confirmedHome, const GeoPoint(41.3, 69.3));
    expect(state.home?.country.code, 'UZ');
    expect(state.savingHome, isFalse);
    await cubit.close();
  });

  test('"I don\'t live in these photos" leaves no home', () async {
    final (cubit, prefs) = await _loaded();

    await cubit.chooseNoHome();

    final state = cubit.state as YourCountriesLoaded;
    expect(prefs.stored.homeRejected, isTrue);
    expect(state.home, isNull);
    await cubit.close();
  });

  test('no scan yet → error', () async {
    final prefs = FakePreferencesRepository();
    final scans = FakeScanRepository();
    final cubit = YourCountriesCubit(
      GetLatestScanUseCase(scans),
      GetTripPreferencesUseCase(prefs),
      SaveTripPreferencesUseCase(prefs),
      GetPhotoThumbnailUseCase(FakePhotoRepository()),
      ChooseHomeUseCase(prefs, scans, FakeCountryRepository(const {})),
      GetCountryOutlinesUseCase(FakeCountryRepository(const {})),
    );

    await cubit.load();

    expect(cubit.state, isA<YourCountriesError>());
    await cubit.close();
  });
}
