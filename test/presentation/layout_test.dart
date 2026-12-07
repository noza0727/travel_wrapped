import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/home_area.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/entities/located_photo.dart';
import 'package:travel_wrapped/domain/usecases/get_country_album.dart';
import 'package:travel_wrapped/domain/usecases/get_country_story.dart';
import 'package:travel_wrapped/domain/usecases/get_latest_scan.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_screen_photo.dart';
import 'package:travel_wrapped/domain/usecases/get_trip_preferences.dart';
import 'package:travel_wrapped/domain/usecases/get_trips.dart';
import 'package:travel_wrapped/domain/usecases/open_photo_settings.dart';
import 'package:travel_wrapped/domain/usecases/request_photo_access.dart';
import 'package:travel_wrapped/domain/usecases/save_story_edits.dart';
import 'package:travel_wrapped/domain/usecases/save_trip_preferences.dart';
import 'package:travel_wrapped/presentation/features/country_story/bloc/country_story_cubit.dart';
import 'package:travel_wrapped/presentation/features/country_story/pages/country_story_page.dart';
import 'package:travel_wrapped/presentation/features/edit_story/bloc/edit_story_cubit.dart';
import 'package:travel_wrapped/presentation/features/edit_story/pages/edit_story_page.dart';
import 'package:travel_wrapped/presentation/features/home/bloc/home_cubit.dart';
import 'package:travel_wrapped/presentation/features/home/pages/home_page.dart';
import 'package:travel_wrapped/presentation/features/loading/bloc/loading_cubit.dart';
import 'package:travel_wrapped/presentation/features/loading/bloc/loading_state.dart';
import 'package:travel_wrapped/presentation/features/loading/pages/loading_page.dart';
import 'package:travel_wrapped/presentation/features/permission/bloc/permission_cubit.dart';
import 'package:travel_wrapped/presentation/features/permission/pages/permission_page.dart';
import 'package:travel_wrapped/presentation/features/welcome/pages/welcome_page.dart';
import 'package:travel_wrapped/presentation/features/your_countries/bloc/your_countries_cubit.dart';
import 'package:travel_wrapped/presentation/features/your_countries/pages/your_countries_page.dart';

import '../fakes/fake_repositories.dart';
import '../helpers/layout_harness.dart';
import '../helpers/seeded_loading_cubit.dart';

// Worst-case content: the longest country names and big numbers.
const _congo = Country(code: 'CD', name: 'Democratic Republic of the Congo');
const _bosnia = Country(code: 'BA', name: 'Bosnia and Herzegovina');
const _stVincent = Country(
  code: 'VC',
  name: 'Saint Vincent and the Grenadines',
);

CountryVisit _visit(Country c, {int days = 365, int photos = 14210}) =>
    CountryVisit(
      country: c,
      photoCount: photos,
      dayCount: days,
      firstTakenAt: DateTime(2025, 12, 28),
      lastTakenAt: DateTime(2026, 11, 30),
      coverPhotoId: 'cover-${c.code}',
    );

final _scan = LibraryScan(
  scanned: 123456,
  total: 123456,
  photos: [
    for (var d = 1; d <= 3; d++)
      LocatedPhoto(
        id: 'congo-$d',
        takenAt: DateTime(2026, 9, d),
        location: const GeoPoint(-4.3, 15.3),
        country: _congo,
      ),
  ],
  home: const HomeArea(
    center: GeoPoint(0, 0),
    country: _bosnia,
    photoCount: 1234567,
    coverPhotoId: 'home',
  ),
  visits: [
    _visit(_congo),
    _visit(_bosnia, days: 12, photos: 345),
    _visit(_stVincent, days: 1, photos: 2),
  ],
  photosWithoutLocation: 0,
  isComplete: true,
);

List<FoundCountry> get _found => [
  for (final c in [_congo, _bosnia, _stVincent]) FoundCountry(country: c),
];

FakeScanRepository _scans({bool empty = false}) =>
    FakeScanRepository()..saved = empty ? null : _scan;

GetCountryAlbumUseCase _album() =>
    GetCountryAlbumUseCase(_scans(), FakeStoryEditsRepository());

/// Every screen and state worth checking, built fresh per test.
final Map<String, Widget Function()> _screens = {
  'Welcome': () => const WelcomePage(),
  'Permission': () {
    final photos = FakePhotoRepository();
    return BlocProvider(
      create: (_) => PermissionCubit(
        RequestPhotoAccessUseCase(photos),
        OpenPhotoSettingsUseCase(photos),
      ),
      child: const PermissionPage(),
    );
  },
  'Loading – scanning': () => BlocProvider<LoadingCubit>(
    create: (_) => SeededLoadingCubit(
      LoadingState.scanning(photoCount: 123456, found: _found),
    ),
    child: const LoadingPage(),
  ),
  'Loading – done': () => BlocProvider<LoadingCubit>(
    create: (_) => SeededLoadingCubit(
      LoadingState.done(photoCount: 123456, found: _found),
    ),
    child: const LoadingPage(),
  ),
  'Loading – empty': () => BlocProvider<LoadingCubit>(
    create: (_) => SeededLoadingCubit(const LoadingState.empty()),
    child: const LoadingPage(),
  ),
  'Loading – error': () => BlocProvider<LoadingCubit>(
    create: (_) => SeededLoadingCubit(
      const LoadingState.error('The photo library could not be read.'),
    ),
    child: const LoadingPage(),
  ),
  'Your countries': () {
    final prefs = FakePreferencesRepository();
    return BlocProvider(
      create: (_) => YourCountriesCubit(
        GetLatestScanUseCase(_scans()),
        GetTripPreferencesUseCase(prefs),
        SaveTripPreferencesUseCase(prefs),
        GetPhotoThumbnailUseCase(FakePhotoRepository()),
      )..load(),
      child: const YourCountriesPage(),
    );
  },
  'Home – trips': () => BlocProvider(
    create: (_) => HomeCubit(
      GetTripsUseCase(
        _scans(),
        FakePreferencesRepository(),
        FakeStoryEditsRepository(),
      ),
      GetPhotoThumbnailUseCase(FakePhotoRepository()),
    )..load(),
    child: const HomePage(),
  ),
  'Home – error': () => BlocProvider(
    create: (_) => HomeCubit(
      GetTripsUseCase(
        _scans(empty: true),
        FakePreferencesRepository(),
        FakeStoryEditsRepository(),
      ),
      GetPhotoThumbnailUseCase(FakePhotoRepository()),
    )..load(),
    child: const HomePage(),
  ),
  'Country story': () => BlocProvider(
    create: (_) => CountryStoryCubit(
      GetCountryStoryUseCase(_album()),
      GetScreenPhotoUseCase(FakePhotoRepository()),
      GetPhotoThumbnailUseCase(FakePhotoRepository()),
    )..load(_congo.code),
    child: CountryStoryPage(code: _congo.code),
  ),
  'Edit story': () => BlocProvider(
    create: (_) => EditStoryCubit(
      _album(),
      SaveStoryEditsUseCase(FakeStoryEditsRepository()),
      GetPhotoThumbnailUseCase(FakePhotoRepository()),
      GetScreenPhotoUseCase(FakePhotoRepository()),
    )..load(_congo.code),
    child: EditStoryPage(code: _congo.code),
  ),
};

void main() {
  setUpAll(loadAppFonts);

  for (final phone in phones) {
    for (final scale in textScales) {
      group('${phone.name}, text ×$scale', () {
        for (final MapEntry(key: name, value: build) in _screens.entries) {
          testWidgets('$name fits without overflow', (tester) async {
            await pumpPage(tester, build(), phone: phone, textScale: scale);

            expect(tester.takeException(), isNull);
            expectNoClippedText(tester);
          });
        }
      });
    }
  }
}
