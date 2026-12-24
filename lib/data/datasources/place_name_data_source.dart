import 'dart:ui' show Locale;

import 'package:geocoding/geocoding.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:travel_wrapped/core/errors/exceptions.dart';

/// Looks up a place name for coordinates.
///
/// Temporary: uses the phone's platform geocoder (Apple / Google), which
/// sends the coordinates to them. Moves to the backend later; see
/// docs/backend-migration.md.
abstract class PlaceNameDataSource {
  /// City or area at (`lat`, `lon`), named in [language] (a code like
  /// `ru`), or `null` if there is none (open sea).
  /// Throws [PlaceNameException] when offline or rate limited.
  Future<String?> lookup(double lat, double lon, String language);
}

/// [PlaceNameDataSource] using the `geocoding` package.
class GeocodingPlaceNameDataSource implements PlaceNameDataSource {
  GeocodingPlaceNameDataSource(this._geocoding);

  final Geocoding _geocoding;

  @override
  Future<String?> lookup(double lat, double lon, String language) async {
    try {
      final marks = await _geocoding.placemarkFromCoordinates(
        lat,
        lon,
        locale: Locale(language),
      );
      final mark = marks.firstOrNull;
      if (mark == null) return null;
      return [
        mark.locality,
        mark.subAdministrativeArea,
        mark.administrativeArea,
      ].firstWhere((n) => n != null && n.isNotEmpty, orElse: () => null);
    } on Exception catch (e) {
      // Offline, rate limited, or no geocoder on this phone.
      throw PlaceNameException(e.toString());
    }
  }
}

/// Place names already looked up, kept on the device so each place is
/// asked for once. Temporary like the geocoder; see
/// docs/backend-migration.md.
abstract class PlaceNameCacheDataSource {
  /// Names by key; an empty name means "looked up, nothing there".
  /// Throws [CacheException] if stored data can't be read.
  Future<Map<String, String>> read();

  /// Saves all names. Throws [CacheException] on failure.
  Future<void> write(Map<String, String> names);
}

/// [PlaceNameCacheDataSource] backed by `shared_preferences`.
class SharedPreferencesPlaceNameCache implements PlaceNameCacheDataSource {
  SharedPreferencesPlaceNameCache(this._prefs);

  final SharedPreferencesAsync _prefs;

  static const _key = 'place_names_v1';

  @override
  Future<Map<String, String>> read() async {
    try {
      final stored = await _prefs.getStringList(_key) ?? const [];
      return {
        for (final line in stored)
          if (line.split('\t') case [final key, final name]) key: name,
      };
    } on Object catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<void> write(Map<String, String> names) async {
    try {
      await _prefs.setStringList(_key, [
        for (final MapEntry(:key, :value) in names.entries) '$key\t$value',
      ]);
    } on Object catch (e) {
      throw CacheException(e.toString());
    }
  }
}
