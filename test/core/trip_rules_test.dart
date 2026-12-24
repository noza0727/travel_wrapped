import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/core/config/trip_rules.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/usecases/get_place_names.dart';

import '../fakes/fake_repositories.dart';
import '../helpers/journey_fixtures.dart';

/// [TripRules.defaults] with home reaching [homeRadiusKm].
TripRules _withHomeRadius(double homeRadiusKm) {
  const d = TripRules.defaults;
  return TripRules(
    homeRadiusKm: homeRadiusKm,
    minHomeDays: d.minHomeDays,
    minHomeSpanDays: d.minHomeSpanDays,
    newTripGapDays: d.newTripGapDays,
    sameAreaKm: d.sameAreaKm,
    sameAreaGapDays: d.sameAreaGapDays,
    outingMaxKm: d.outingMaxKm,
    outingMaxDays: d.outingMaxDays,
    livedInMinDays: d.livedInMinDays,
    livedInMinSpanDays: d.livedInMinSpanDays,
    newPlaceKm: d.newPlaceKm,
    daySplitKm: d.daySplitKm,
    flightMinKm: d.flightMinKm,
    layoverMaxDays: d.layoverMaxDays,
    layoverMaxPhotos: d.layoverMaxPhotos,
    coastToleranceDeg: d.coastToleranceDeg,
  );
}

void main() {
  tearDown(() => TripRules.use(TripRules.defaults));

  test('the app uses the defaults unless told otherwise', () {
    expect(TripRules.current, same(TripRules.defaults));
    expect(TripRules.defaults.homeRadiusKm, 50);
  });

  test('switched rules take effect: a wider home keeps a place home', () async {
    // ~100 km north of home: away by default, home with a 200 km radius.
    const nearby = GeoPoint(42.2, 69.3);
    Future<List<List<GeoPoint>>> asked() async {
      final names = FakePlaceNameRepository();
      final scans = FakeScanRepository()..saved = finishedScan(const []);
      await GetPlaceNamesUseCase(names, scans)(
        const PlacePointsParams([nearby]),
      );
      return names.asked;
    }

    expect(await asked(), [
      [nearby],
    ]);
    TripRules.use(_withHomeRadius(200));
    expect(await asked(), isEmpty);
  });
}
