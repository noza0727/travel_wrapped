import 'dart:typed_data';

import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';

/// Where each visited country's name tag goes on the recap map.
///
/// The map's own name spot sits on a country's biggest part (Malaysia's on
/// Borneo, Indonesia's on Sumatra). When the user was only on another part
/// (Penang, Bali), the tag moves to the middle of that part instead.
class RecapCountrySpots {
  RecapCountrySpots._();

  /// A spot for every country in [recap] that has a name spot in
  /// [labels].
  static Map<String, GeoPoint> of(
    TravelRecap recap,
    List<CountryOutline> outlines,
    List<MapLabel> labels,
  ) {
    final named = {
      for (final l in labels)
        if (l.countryCode case final code?) code: l.point,
    };
    final shapes = {for (final o in outlines) o.country.code: o};
    return {
      for (final country in recap.countries)
        if (named[country.code] case final spot?)
          country.code: _spot(spot, shapes[country.code], [
            for (final c in recap.cities)
              if (c.country.code == country.code) c.location,
          ]),
    };
  }

  /// [spot] if it is on a part of [outline] the user visited, else the
  /// middle of the first visited part.
  static GeoPoint _spot(
    GeoPoint spot,
    CountryOutline? outline,
    List<GeoPoint> visits,
  ) {
    if (outline == null || visits.isEmpty) return spot;
    final parts = [
      for (final polygon in outline.polygons)
        if (visits.any((v) => _contains(polygon.first, v))) polygon.first,
    ];
    if (parts.isEmpty || parts.any((ring) => _contains(ring, spot))) {
      return spot;
    }
    return _middle(parts.first);
  }

  /// Whether [point] is inside [ring] (flat `[lon, lat, ...]`), by
  /// counting border crossings.
  static bool _contains(Float64List ring, GeoPoint point) {
    final x = point.longitude;
    final y = point.latitude;
    var inside = false;
    for (var i = 0, j = ring.length - 2; i < ring.length; j = i, i += 2) {
      final (xi, yi, xj, yj) = (ring[i], ring[i + 1], ring[j], ring[j + 1]);
      if ((yi > y) != (yj > y) && x < (xj - xi) * (y - yi) / (yj - yi) + xi) {
        inside = !inside;
      }
    }
    return inside;
  }

  /// Centre of [ring]'s bounding box.
  static GeoPoint _middle(Float64List ring) {
    var (minLon, minLat, maxLon, maxLat) = (180.0, 90.0, -180.0, -90.0);
    for (var i = 0; i < ring.length; i += 2) {
      if (ring[i] < minLon) minLon = ring[i];
      if (ring[i] > maxLon) maxLon = ring[i];
      if (ring[i + 1] < minLat) minLat = ring[i + 1];
      if (ring[i + 1] > maxLat) maxLat = ring[i + 1];
    }
    return GeoPoint((minLat + maxLat) / 2, (minLon + maxLon) / 2);
  }
}
