import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/core/errors/exceptions.dart';
import 'package:travel_wrapped/data/datasources/place_name_data_source.dart';
import 'package:travel_wrapped/data/repositories/place_name_repository_impl.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';

/// Answers from a table; throws (like offline) after [failAfter] lookups.
class _Geocoder implements PlaceNameDataSource {
  _Geocoder(this.table, {this.failAfter});

  final Map<double, String?> table;
  final int? failAfter;
  final asked = <double>[];
  final languages = <String>[];

  @override
  Future<String?> lookup(double lat, double lon, String language) async {
    if (failAfter != null && asked.length >= failAfter!) {
      throw const PlaceNameException();
    }
    asked.add(lat);
    languages.add(language);
    return table[lat];
  }
}

class _Cache implements PlaceNameCacheDataSource {
  Map<String, String> stored = {};

  @override
  Future<Map<String, String>> read() async => stored;

  @override
  Future<void> write(Map<String, String> names) async => stored = {...names};
}

const _bangkok = GeoPoint(13.75, 100.5);
const _bangkokNearby = GeoPoint(13.751, 100.502);
const _krabi = GeoPoint(8.09, 98.91);
const _sea = GeoPoint(0.5, 90.5);

void main() {
  test('looks a place up once, then answers from the cache', () async {
    final geocoder = _Geocoder({13.75: 'Bangkok'});
    final cache = _Cache();

    final first = await PlaceNameRepositoryImpl(
      geocoder,
      cache,
      () => 'en',
    ).names([_bangkok]);
    // A new repository (e.g. next launch) reads the saved names.
    final again = await PlaceNameRepositoryImpl(
      geocoder,
      cache,
      () => 'en',
    ).names([_bangkok, _bangkokNearby]);

    expect(first.getOrElse((_) => {}), {_bangkok: 'Bangkok'});
    expect(again.getOrElse((_) => {}), {
      _bangkok: 'Bangkok',
      _bangkokNearby: 'Bangkok',
    });
    expect(geocoder.asked, [13.75], reason: 'nearby stops share a lookup');
  });

  test('offline: keeps what it has and asks for the rest next time', () async {
    final cache = _Cache();
    final offline = _Geocoder({13.75: 'Bangkok', 8.09: 'Krabi'}, failAfter: 1);

    final result = await PlaceNameRepositoryImpl(
      offline,
      cache,
      () => 'en',
    ).names([_bangkok, _krabi]);

    expect(result.getOrElse((_) => {}), {_bangkok: 'Bangkok'});
    expect(cache.stored.values, ['Bangkok']);
  });

  test('a place with no name is remembered and left out', () async {
    final geocoder = _Geocoder({0.5: null});
    final repo = PlaceNameRepositoryImpl(geocoder, _Cache(), () => 'en');

    expect((await repo.names([_sea])).getOrElse((_) => {}), isEmpty);
    await repo.names([_sea]);
    expect(geocoder.asked, [0.5]);
  });

  test('names are kept apart by language', () async {
    final cache = _Cache()..stored = {'13.75,100.50': 'Bangkok'};
    final geocoder = _Geocoder({13.75: 'Бангкок'});
    var language = 'ru';
    final repo = PlaceNameRepositoryImpl(geocoder, cache, () => language);

    final russian = await repo.names([_bangkok]);
    language = 'en';
    final english = await repo.names([_bangkok]);

    expect(russian.getOrElse((_) => {}), {_bangkok: 'Бангкок'});
    // Names saved before the app had languages still count as English.
    expect(english.getOrElse((_) => {}), {_bangkok: 'Bangkok'});
    expect(geocoder.languages, ['ru']);
  });
}
