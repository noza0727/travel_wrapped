import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/domain/entities/country.dart';

/// A country's borders, for drawing maps on the device.
class CountryOutline extends Equatable {
  /// Creates an outline.
  const CountryOutline({
    required this.country,
    required this.box,
    required this.polygons,
  });

  final Country country;

  /// Bounding box: `[minLon, minLat, maxLon, maxLat]`.
  final Float64List box;

  /// Polygons, each a list of rings: the outer border first, then holes.
  /// A ring is a flat `[lon, lat, lon, lat, ...]` list.
  final List<List<Float64List>> polygons;

  /// Whether the bounding box overlaps the given area.
  bool overlaps({
    required double minLat,
    required double minLon,
    required double maxLat,
    required double maxLon,
  }) =>
      box[0] <= maxLon &&
      box[2] >= minLon &&
      box[1] <= maxLat &&
      box[3] >= minLat;

  @override
  List<Object?> get props => [country];
}
