import 'dart:isolate';

import 'package:flutter/services.dart';
import 'package:travel_wrapped/core/constants/app_assets.dart';
import 'package:travel_wrapped/core/errors/exceptions.dart';
import 'package:travel_wrapped/data/datasources/country_shapes.dart';
import 'package:travel_wrapped/data/models/country_model.dart';
import 'package:travel_wrapped/data/models/country_outline_model.dart';

/// Looks up countries from coordinates using bundled borders. No network.
abstract class CountryBordersDataSource {
  /// Country for each `(lat, lon)` pair, or `null` in open sea.
  /// Throws [GeoDataException] if the borders cannot be loaded.
  Future<List<CountryModel?>> locate(List<(double, double)> points);

  /// Every country's borders. Throws [GeoDataException] if they can't load.
  Future<List<CountryOutlineModel>> outlines();
}

/// [CountryBordersDataSource] backed by `assets/geo/countries.json`.
class CountryBordersDataSourceImpl implements CountryBordersDataSource {
  CountryBordersDataSourceImpl(this._bundle);

  final AssetBundle _bundle;

  /// Cache cell size: ~1 km, so trips with many photos hit the cache.
  static const _cellsPerDegree = 100;

  Future<CountryShapes>? _shapes;
  final _cache = <int, CountryModel?>{};

  @override
  Future<List<CountryModel?>> locate(List<(double, double)> points) async {
    final shapes = await (_shapes ??= _load());
    return [
      for (final (lat, lon) in points)
        _cache.putIfAbsent(_cellKey(lat, lon), () => shapes.locate(lat, lon)),
    ];
  }

  @override
  Future<List<CountryOutlineModel>> outlines() async =>
      (await (_shapes ??= _load())).outlines;

  Future<CountryShapes> _load() async {
    try {
      final json = await _bundle.loadString(AppAssets.countryBorders);
      return await Isolate.run(() => CountryShapes.parse(json));
    } on Object catch (e) {
      _shapes = null;
      throw GeoDataException(e.toString());
    }
  }

  static int _cellKey(double lat, double lon) {
    final row = ((lat + 90) * _cellsPerDegree).floor();
    final col = ((lon + 180) * _cellsPerDegree).floor();
    return row * 360 * _cellsPerDegree + col;
  }
}
