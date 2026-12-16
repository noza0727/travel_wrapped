import 'dart:typed_data';

import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';

/// Turns bundled country borders into flutter_map [Polygon]s in the
/// design's land colors. No tiles, no network.
class CountryPolygons {
  CountryPolygons._();

  static final _cache = Expando<List<Polygon>>();

  /// Every country in [outlines], built once per list and then reused.
  static List<Polygon> all(List<CountryOutline> outlines) =>
      _cache[outlines] ??= [
        for (final o in outlines) ..._build(o, visited: false),
      ];

  /// Every country in [outlines], with [visitedCodes] in the visited fill.
  /// Not cached: build it once per change of either argument.
  static List<Polygon> world(
    List<CountryOutline> outlines,
    Set<String> visitedCodes,
  ) => [
    for (final o in outlines)
      ..._build(o, visited: visitedCodes.contains(o.country.code)),
  ];

  /// Only the countries within [spanDeg] degrees of [center];
  /// [visitedCode]'s country gets the visited fill.
  static List<Polygon> around(
    List<CountryOutline> outlines,
    GeoPoint center, {
    required double spanDeg,
    String? visitedCode,
  }) => [
    for (final o in outlines)
      if (o.overlaps(
        minLat: center.latitude - spanDeg,
        minLon: center.longitude - spanDeg,
        maxLat: center.latitude + spanDeg,
        maxLon: center.longitude + spanDeg,
      ))
        ..._build(o, visited: o.country.code == visitedCode),
  ];

  static Iterable<Polygon> _build(
    CountryOutline outline, {
    required bool visited,
  }) => outline.polygons
      .where((rings) => rings.isNotEmpty)
      .map(
        (rings) => Polygon(
          points: _points(rings.first),
          holePointsList: [for (final hole in rings.skip(1)) _points(hole)],
          color: visited ? AppColors.mapVisited : AppColors.mapLand,
          borderColor: visited
              ? AppColors.mapVisitedBorder
              : AppColors.mapBorder,
          borderStrokeWidth: AppSizes.mapBorderWidth,
        ),
      );

  static List<LatLng> _points(Float64List ring) => [
    for (var i = 0; i + 1 < ring.length; i += 2) LatLng(ring[i + 1], ring[i]),
  ];
}

/// Converts a domain point to flutter_map's [LatLng].
extension GeoPointLatLng on GeoPoint {
  LatLng get latLng => LatLng(latitude, longitude);
}
