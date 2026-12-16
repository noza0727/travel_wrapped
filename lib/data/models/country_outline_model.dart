import 'dart:typed_data';

import 'package:travel_wrapped/data/models/country_model.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';

/// One country's borders as parsed by `CountryShapes`.
///
/// Not freezed/JSON: the rings are parsed straight into [Float64List]s in an
/// isolate, which a generated `fromJson` can't do without copying them.
class CountryOutlineModel {
  /// Creates an outline model.
  const CountryOutlineModel({
    required this.country,
    required this.box,
    required this.polygons,
  });

  final CountryModel country;

  /// `[minLon, minLat, maxLon, maxLat]`.
  final Float64List box;

  /// Polygons of flat `[lon, lat, ...]` rings, outer border first.
  final List<List<Float64List>> polygons;
}

/// Converts a [CountryOutlineModel] into a domain [CountryOutline].
extension CountryOutlineModelMapper on CountryOutlineModel {
  CountryOutline toEntity() =>
      CountryOutline(country: country.toEntity(), box: box, polygons: polygons);
}
