import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/core/l10n/app_localizations.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/home_area.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/entities/located_photo.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/domain/usecases/build_journeys.dart';
import 'package:travel_wrapped/domain/usecases/choose_home.dart';
import 'package:travel_wrapped/domain/usecases/find_country.dart';
import 'package:travel_wrapped/domain/usecases/get_country_album.dart';
import 'package:travel_wrapped/domain/usecases/get_country_outlines.dart';
import 'package:travel_wrapped/domain/usecases/get_map_details.dart';
import 'package:travel_wrapped/domain/usecases/get_country_story.dart';
import 'package:travel_wrapped/domain/usecases/get_latest_scan.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_pin_photos.dart';
import 'package:travel_wrapped/domain/usecases/get_place_names.dart';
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
import 'package:travel_wrapped/presentation/features/pick_home/bloc/pick_home_cubit.dart';
import 'package:travel_wrapped/presentation/features/pick_home/pages/pick_home_page.dart';
import 'package:travel_wrapped/presentation/features/trip_map/bloc/trip_map_cubit.dart';
import 'package:travel_wrapped/presentation/features/trip_map/bloc/trip_map_state.dart';
import 'package:travel_wrapped/presentation/features/trip_map/pages/trip_map_page.dart';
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

Widget _yourCountries({
  bool homeFound = true,
  TripPreferences prefs = const TripPreferences(),
}) {
  final preferences = FakePreferencesRepository()..stored = prefs;
  final scans = FakeScanRepository()
    ..saved = homeFound
        ? _scan
        : _scan.withSummary(home: null, visits: _scan.visits);
  final countries = FakeCountryRepository(const {});
  return BlocProvider(
    create: (_) => YourCountriesCubit(
      GetLatestScanUseCase(scans),
      GetTripPreferencesUseCase(preferences),
      SaveTripPreferencesUseCase(preferences),
      GetPhotoThumbnailUseCase(FakePhotoRepository()),
      ChooseHomeUseCase(preferences, scans, countries),
      GetCountryOutlinesUseCase(countries),
    )..load(),
    child: const YourCountriesPage(),
  );
}

Widget _tripMap({bool empty = false, bool focused = false}) {
  final scans = FakeScanRepository()
    ..saved = empty
        ? const LibraryScan(
            scanned: 0,
            total: 0,
            photos: [],
            home: null,
            visits: [],
            photosWithoutLocation: 0,
            isComplete: true,
          )
        : _scan;
  final prefs = FakePreferencesRepository();
  return BlocProvider(
    create: (_) => TripMapCubit(
      BuildJourneysUseCase(scans, prefs),
      GetTripsUseCase(scans, prefs, FakeStoryEditsRepository()),
      GetCountryOutlinesUseCase(FakeCountryRepository(const {})),
      GetMapDetailsUseCase(FakeMapDetailsRepository()),
      GetPhotoThumbnailUseCase(FakePhotoRepository()),
      GetPlaceNamesUseCase(FakePlaceNameRepository(), FakeScanRepository()),
      GetPinPhotosUseCase(FakePinPhotoRepository()),
    ),
    // Loads, then puts the newest trip in focus.
    child: Builder(
      builder: (context) {
        final cubit = context.read<TripMapCubit>();
        if (cubit.state is TripMapInitial) {
          cubit.load().then((_) {
            final state = cubit.state;
            if (focused && state is TripMapLoaded) {
              cubit.select(state.journeys.firstOrNull?.id);
            }
          });
        }
        return const TripMapPage();
      },
    ),
  );
}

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
      const LoadingState.error(PhotoLibraryFailure('no access')),
    ),
    child: const LoadingPage(),
  ),
  'Your countries – is this home?': () => _yourCountries(),
  'Your countries – home confirmed': () => _yourCountries(
    prefs: const TripPreferences(confirmedHome: GeoPoint(0, 0)),
  ),
  'Your countries – no home found': () => _yourCountries(homeFound: false),
  'Your countries – no home': () => _yourCountries(
    homeFound: false,
    prefs: const TripPreferences(homeRejected: true),
  ),
  'Pick home on map': () {
    final countries = FakeCountryRepository(const {});
    final prefs = FakePreferencesRepository();
    return BlocProvider(
      create: (_) => PickHomeCubit(
        GetCountryOutlinesUseCase(countries),
        GetLatestScanUseCase(_scans()),
        FindCountryUseCase(countries),
        ChooseHomeUseCase(prefs, _scans(), countries),
      )..load(),
      child: const PickHomePage(),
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
  'Map – trips': _tripMap,
  'Map – no trips': () => _tripMap(empty: true),
  'Map – one trip': () => _tripMap(focused: true),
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
      for (final locale in AppLocalizations.supportedLocales) {
        group('${phone.name}, text ×$scale, $locale', () {
          for (final MapEntry(key: name, value: build) in _screens.entries) {
            testWidgets('$name fits without overflow', (tester) async {
              await pumpPage(
                tester,
                build(),
                phone: phone,
                textScale: scale,
                locale: locale,
              );

              expect(tester.takeException(), isNull);
              expectNoClippedText(tester);
            });
          }
        });
      }
    }
  }
}
