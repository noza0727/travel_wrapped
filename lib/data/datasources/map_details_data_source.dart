import 'dart:isolate';

import 'package:flutter/services.dart';
import 'package:travel_wrapped/core/constants/app_assets.dart';
import 'package:travel_wrapped/core/errors/exceptions.dart';
import 'package:travel_wrapped/data/models/map_details_model.dart';

/// Base map names, rivers and lakes from a bundled file. No network.
abstract class MapDetailsDataSource {
  /// The parsed details. Throws [GeoDataException] if they can't load.
  Future<MapDetailsModel> details();
}

/// [MapDetailsDataSource] backed by `assets/geo/map_details.json`.
class MapDetailsDataSourceImpl implements MapDetailsDataSource {
  MapDetailsDataSourceImpl(this._bundle);

  final AssetBundle _bundle;
  Future<MapDetailsModel>? _details;

  @override
  Future<MapDetailsModel> details() => _details ??= _load();

  Future<MapDetailsModel> _load() async {
    try {
      final json = await _bundle.loadString(AppAssets.mapDetails);
      return await Isolate.run(() => MapDetailsModel.parse(json));
    } on Object catch (e) {
      _details = null;
      throw GeoDataException(e.toString());
    }
  }
}
