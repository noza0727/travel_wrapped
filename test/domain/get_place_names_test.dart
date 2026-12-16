import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/usecases/get_place_names.dart';

import '../fakes/fake_repositories.dart';
import '../helpers/journey_fixtures.dart';

void main() {
  test('points near home are never sent for naming', () async {
    const nearHome = GeoPoint(41.33, 69.30);
    final names = FakePlaceNameRepository({bangkok.at: 'Bangkok'});
    final scans = FakeScanRepository()..saved = finishedScan(const []);

    final result = await GetPlaceNamesUseCase(names, scans)(
      PlacePointsParams([nearHome, home.center, bangkok.at]),
    );

    expect(names.asked, [
      [bangkok.at],
    ]);
    expect(result.getOrElse((_) => {}), {bangkok.at: 'Bangkok'});
  });

  test('only home points: nothing is sent at all', () async {
    final names = FakePlaceNameRepository();
    final scans = FakeScanRepository()..saved = finishedScan(const []);

    await GetPlaceNamesUseCase(names, scans)(PlacePointsParams([home.center]));

    expect(names.asked, isEmpty);
  });
}
