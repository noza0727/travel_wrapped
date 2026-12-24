import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/exceptions.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/data/datasources/place_name_data_source.dart';
import 'package:travel_wrapped/data/datasources/short_place_name.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/repositories/place_name_repository.dart';

/// [PlaceNameRepository] on the device: the cache first, then the platform
/// geocoder one place at a time (it is rate limited), saving what it learns.
/// Temporary until the backend names places; see docs/backend-migration.md.
class PlaceNameRepositoryImpl implements PlaceNameRepository {
  PlaceNameRepositoryImpl(this._geocoder, this._cache, this._language);

  final PlaceNameDataSource _geocoder;
  final PlaceNameCacheDataSource _cache;

  /// The app's language code now; places are named in it.
  final String Function() _language;

  /// Cache keys round to 0.01° (~1 km): nearby stops share one lookup.
  static const _keyDigits = 2;

  Map<String, String>? _known;

  @override
  Future<Either<Failure, Map<GeoPoint, String>>> names(
    List<GeoPoint> points,
  ) async {
    final language = _language();
    final known = _known ??= await _readCache();
    var learned = false;
    for (final point in points) {
      final key = _key(point, language);
      if (known.containsKey(key)) continue;
      try {
        known[key] =
            await _geocoder.lookup(point.latitude, point.longitude, language) ??
            '';
        learned = true;
      } on PlaceNameException {
        // Offline or rate limited: stop here and try the rest next time.
        break;
      }
    }
    if (learned) await _writeCache(known);
    return Right({
      for (final point in points)
        // Shortened on the way out, so names saved before get it too.
        if (known[_key(point, language)] case final String name
            when name.isNotEmpty)
          point: shortPlaceName(name),
    });
  }

  Future<Map<String, String>> _readCache() async {
    try {
      return {...await _cache.read()};
    } on CacheException {
      return {};
    }
  }

  Future<void> _writeCache(Map<String, String> names) async {
    try {
      await _cache.write(names);
    } on CacheException {
      // Names still show this session; they'll be looked up again later.
    }
  }

  /// English names have no prefix, as saved before there were languages.
  static String _key(GeoPoint p, String language) =>
      '${language == 'en' ? '' : '$language:'}'
      '${p.latitude.toStringAsFixed(_keyDigits)},'
      '${p.longitude.toStringAsFixed(_keyDigits)}';
}
