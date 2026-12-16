import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:travel_wrapped/data/models/country_model.dart';
import 'package:travel_wrapped/data/models/country_outline_model.dart';

/// Offline country borders with point-in-polygon lookup.
///
/// Rings are flat `[lon, lat, lon, lat, ...]` lists from Natural Earth 1:50m.
class CountryShapes {
  CountryShapes._(this._shapes);

  /// Parses the compact JSON from `assets/geo/countries.json`.
  /// Heavy — run it off the UI thread with `Isolate.run`.
  factory CountryShapes.parse(String json) {
    final raw = jsonDecode(json) as List<dynamic>;
    return CountryShapes._([
      for (final item in raw.cast<Map<String, dynamic>>())
        _Shape.fromJson(item),
    ]);
  }

  /// Photos off the coast, or on small islands missing from the 1:50m
  /// borders (Koh Tao, Phi Phi, Gili), count for the nearest country within
  /// this distance (~55 km). Measured worst case for popular islands: 0.33°.
  static const coastToleranceDeg = 0.5;

  final List<_Shape> _shapes;

  /// Every country's borders, for drawing maps.
  List<CountryOutlineModel> get outlines => [
    for (final s in _shapes)
      CountryOutlineModel(country: s.country, box: s.box, polygons: s.polygons),
  ];

  /// Country containing [lat]/[lon], or the nearest one within
  /// [coastToleranceDeg]; `null` in open sea.
  CountryModel? locate(double lat, double lon) {
    for (final s in _shapes) {
      if (s.boxContains(lat, lon, 0) && s.contains(lat, lon)) return s.country;
    }
    _Shape? best;
    var bestDist = coastToleranceDeg;
    for (final s in _shapes) {
      if (!s.boxContains(lat, lon, coastToleranceDeg)) continue;
      final d = s.distanceTo(lat, lon);
      if (d < bestDist) {
        bestDist = d;
        best = s;
      }
    }
    return best?.country;
  }
}

class _Shape {
  _Shape(this.country, this.box, this.polygons);

  factory _Shape.fromJson(Map<String, dynamic> json) {
    final b = (json['b'] as List<dynamic>).cast<num>();
    final polys = (json['p'] as List<dynamic>)
        .map(
          (poly) => (poly as List<dynamic>)
              .map(
                (ring) => Float64List.fromList(
                  (ring as List<dynamic>)
                      .map((v) => (v as num).toDouble())
                      .toList(),
                ),
              )
              .toList(),
        )
        .toList();
    return _Shape(
      CountryModel.fromJson(json),
      Float64List.fromList(b.map((v) => v.toDouble()).toList()),
      polys,
    );
  }

  final CountryModel country;

  /// `[minLon, minLat, maxLon, maxLat]`.
  final Float64List box;
  final List<List<Float64List>> polygons;

  bool boxContains(double lat, double lon, double pad) =>
      lon >= box[0] - pad &&
      lat >= box[1] - pad &&
      lon <= box[2] + pad &&
      lat <= box[3] + pad;

  /// Even-odd ray casting over all rings of each polygon (handles holes).
  bool contains(double lat, double lon) {
    for (final rings in polygons) {
      var inside = false;
      for (final r in rings) {
        for (var i = 0, j = r.length - 2; i < r.length; j = i, i += 2) {
          final xi = r[i], yi = r[i + 1], xj = r[j], yj = r[j + 1];
          if ((yi > lat) != (yj > lat) &&
              lon < (xj - xi) * (lat - yi) / (yj - yi) + xi) {
            inside = !inside;
          }
        }
      }
      if (inside) return true;
    }
    return false;
  }

  /// Shortest distance to any border edge, in degrees of latitude.
  double distanceTo(double lat, double lon) {
    final k = math.cos(lat * math.pi / 180);
    var best = double.infinity;
    for (final rings in polygons) {
      for (final r in rings) {
        for (var i = 0; i + 3 < r.length; i += 2) {
          final d = _segmentDistance(
            lon * k,
            lat,
            r[i] * k,
            r[i + 1],
            r[i + 2] * k,
            r[i + 3],
          );
          if (d < best) best = d;
        }
      }
    }
    return best;
  }

  static double _segmentDistance(
    double px,
    double py,
    double ax,
    double ay,
    double bx,
    double by,
  ) {
    final dx = bx - ax, dy = by - ay;
    final len2 = dx * dx + dy * dy;
    final t = len2 == 0
        ? 0.0
        : (((px - ax) * dx + (py - ay) * dy) / len2).clamp(0.0, 1.0);
    final cx = ax + t * dx - px, cy = ay + t * dy - py;
    return math.sqrt(cx * cx + cy * cy);
  }
}
