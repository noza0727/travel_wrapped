import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/usecases/build_journeys.dart';
import 'package:travel_wrapped/domain/usecases/get_country_outlines.dart';
import 'package:travel_wrapped/domain/usecases/get_latest_scan.dart';
import 'package:travel_wrapped/domain/usecases/get_map_details.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_pin_photos.dart';
import 'package:travel_wrapped/domain/usecases/get_place_names.dart';
import 'package:travel_wrapped/domain/usecases/get_trips.dart';
import 'package:travel_wrapped/presentation/common/country_polygons.dart';
import 'package:travel_wrapped/presentation/features/trip_map/bloc/trip_map_cubit.dart';
import 'package:travel_wrapped/presentation/features/trip_map/bloc/trip_map_state.dart';
import 'package:travel_wrapped/presentation/features/trip_map/pages/trip_map_page.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/home_marker_layer.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/place_photos_preview.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/place_row.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/trip_pin.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/trip_pins_layer.dart';

import '../../fakes/fake_repositories.dart';
import '../../helpers/journey_fixtures.dart';
import '../../helpers/layout_harness.dart';

/// Penang → Kuala Lumpur → Krabi in June; a day trip near Ipoh in March,
/// whose dot shows (grey) while the June trip is open.
final Place _ipoh = (at: const GeoPoint(4.6, 101.1), country: penang.country);

TripMapCubit _cubit() {
  final photos = [
    ...stay(_ipoh, DateTime(2025, 3, 1), 3),
    shot(tashkent, DateTime(2025, 3, 10)),
    ...stay(penang, DateTime(2025, 6, 1), 2),
    ...stay(kualaLumpur, DateTime(2025, 6, 3), 2),
    ...stay(krabi, DateTime(2025, 6, 5), 2),
  ];
  final scans = FakeScanRepository()
    ..saved = finishedScan(photos).withSummary(home: home, visits: const []);
  final prefs = FakePreferencesRepository();
  return TripMapCubit(
    BuildJourneysUseCase(scans, prefs),
    GetTripsUseCase(scans, prefs, FakeStoryEditsRepository()),
    GetCountryOutlinesUseCase(FakeCountryRepository(const {})),
    GetMapDetailsUseCase(FakeMapDetailsRepository()),
    GetPhotoThumbnailUseCase(FakePhotoRepository()),
    GetPlaceNamesUseCase(FakePlaceNameRepository(), scans),
    GetPinPhotosUseCase(FakePinPhotoRepository()),
    GetLatestScanUseCase(scans),
  );
}

void main() {
  setUpAll(loadAppFonts);

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('pins, places, grey trips and back all respond', (tester) async {
    final cubit = _cubit();
    await pumpPage(
      tester,
      BlocProvider.value(value: cubit, child: const TripMapPage()),
      phone: phones.last,
      textScale: 1,
    );
    await tester.runAsync(cubit.load);
    await settle(tester);
    TripMapLoaded state() => cubit.state as TripMapLoaded;
    final june = state().journeys.first;
    final march = state().journeys.last;

    // Home gets a 🏠 where every trip starts (off screen here: Tashkent).
    expect(state().home, home.center);
    expect(
      tester.widget<HomeMarkerLayer>(find.byType(HomeMarkerLayer)).home,
      home.center,
    );

    // A trip row opens the trip.
    await tester.tap(find.text(june.title));
    await settle(tester);
    expect(state().selected, june);
    expect(find.byType(PlaceRow), findsWidgets);

    // A pin picks its place, and its row lights up. (The open trip's pins
    // are drawn last, over the other trips' faded ones.)
    await tester.tap(find.byType(TripPin).last);
    await settle(tester);
    final picked = state().placeIndex;
    expect(picked, isNotNull);
    expect(
      tester.widget<PlaceRow>(find.byType(PlaceRow).at(picked!)).highlighted,
      isTrue,
    );

    // The picked place shows a peek at its photos, with a way to see all.
    expect(find.byType(PlacePhotosPreview), findsOneWidget);

    // A row picks its place too.
    final other = picked == 0 ? 1 : 0;
    await tester.tap(find.byType(PlaceRow).at(other));
    await settle(tester);
    expect(state().placeIndex, other);

    // Tapping empty map clears the pick but keeps the trip open, and
    // shrinks the sheet so more of the map shows.
    double sheetTop() => tester.getTopLeft(find.text(AppStrings.yourPlaces)).dy;
    final openTop = sheetTop();
    await tester.tapAt(const Offset(370, 120));
    await settle(tester);
    expect(state().placeIndex, isNull);
    expect(state().selected, june);
    expect(sheetTop(), greaterThan(openTop));

    // The other trip's grey dot opens that trip.
    MapCamera camera() =>
        MapCamera.of(tester.element(find.byType(TripPinsLayer)));
    Offset dotOf(Journey j) =>
        camera().latLngToScreenOffset(j.stops.first.center.latLng);
    await tester.tapAt(dotOf(march));
    await settle(tester);
    expect(state().selected, march);

    // System back closes the trip instead of leaving the tab.
    await tester.binding.handlePopRoute();
    await settle(tester);
    expect(state().selected, isNull);

    // The back button does the same.
    await tester.tap(find.text(june.title));
    await settle(tester);
    await tester.tap(find.bySemanticsLabel('All trips'));
    await settle(tester);
    expect(state().selected, isNull);

    // So does the close button on the sheet.
    await tester.tap(find.text(june.title));
    await settle(tester);
    await tester.tap(find.bySemanticsLabel('Close trip'));
    await settle(tester);
    expect(state().selected, isNull);
  });
}
