import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/usecases/choose_home.dart';
import 'package:travel_wrapped/domain/usecases/find_country.dart';
import 'package:travel_wrapped/domain/usecases/get_country_outlines.dart';
import 'package:travel_wrapped/domain/usecases/get_latest_scan.dart';
import 'package:travel_wrapped/presentation/features/pick_home/bloc/pick_home_cubit.dart';
import 'package:travel_wrapped/presentation/features/pick_home/bloc/pick_home_state.dart';

import '../../fakes/fake_repositories.dart';

const _uz = Country(code: 'UZ', name: 'Uzbekistan');
const _land = GeoPoint(41.31, 69.28);
const _sea = GeoPoint(-30, -30);

const _scan = LibraryScan(
  scanned: 0,
  total: 0,
  photos: [],
  home: null,
  visits: [],
  photosWithoutLocation: 0,
  isComplete: true,
);

Future<(PickHomeCubit, FakePreferencesRepository)> _ready() async {
  final countries = FakeCountryRepository({_land.latitude: _uz});
  final prefs = FakePreferencesRepository();
  final scans = FakeScanRepository()..saved = _scan;
  final cubit = PickHomeCubit(
    GetCountryOutlinesUseCase(countries),
    GetLatestScanUseCase(scans),
    FindCountryUseCase(countries),
    ChooseHomeUseCase(prefs, scans, countries),
  );
  await cubit.load();
  return (cubit, prefs);
}

void main() {
  test('opens on the world when no home was detected', () async {
    final (cubit, _) = await _ready();

    expect(cubit.state, isA<PickHomeReady>());
    expect((cubit.state as PickHomeReady).start, isNull);
    await cubit.close();
  });

  test('a tap on land finds the country and can be saved', () async {
    final (cubit, prefs) = await _ready();

    await cubit.pick(_land);
    expect((cubit.state as PickHomeReady).pickedCountry, _uz);

    await cubit.save();
    expect(cubit.state, isA<PickHomeSaved>());
    expect(prefs.stored.confirmedHome, _land);
    await cubit.close();
  });

  test('a tap on water cannot be saved', () async {
    final (cubit, prefs) = await _ready();

    await cubit.pick(_sea);
    final state = cubit.state as PickHomeReady;
    expect(state.onWater, isTrue);
    expect(state.pickedCountry, isNull);

    await cubit.save();
    expect(cubit.state, isA<PickHomeReady>());
    expect(prefs.stored.confirmedHome, isNull);
    await cubit.close();
  });
}
