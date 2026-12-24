import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';

/// What a name on the map stands for; decides its look.
enum MapLabelKind { ocean, country, capital, city, sea, lake }

/// A name drawn on the base map: a country, city, sea or lake.
class MapLabel extends Equatable {
  /// Creates a label.
  const MapLabel({
    required this.name,
    required this.point,
    required this.minZoom,
    required this.kind,
    this.countryCode,
    this.nameRu,
  });

  /// English name.
  final String name;

  /// Russian name of a city, sea or lake, if known. Countries are
  /// translated by [countryCode] instead.
  final String? nameRu;

  /// Where the name is centered (cities: where the dot is).
  final GeoPoint point;

  /// The name shows from this map zoom on.
  final double minZoom;
  final MapLabelKind kind;

  /// The country's code, for [MapLabelKind.country] labels only.
  final String? countryCode;

  @override
  List<Object?> get props => [name, point, kind];
}

/// A line on the base map, e.g. a river.
class MapLine {
  /// Creates a line.
  const MapLine({required this.minZoom, required this.points});

  /// The line shows from this map zoom on.
  final double minZoom;

  /// A flat `[lon, lat, lon, lat, ...]` list.
  final Float64List points;
}

/// An area on the base map, e.g. a lake.
class MapArea {
  /// Creates an area.
  const MapArea({required this.minZoom, required this.rings});

  /// The area shows from this map zoom on.
  final double minZoom;

  /// The outer ring first, then holes; each a flat `[lon, lat, ...]` list.
  final List<Float64List> rings;
}

/// Everything drawn on the base map besides country shapes: names,
/// rivers and lakes, from bundled public data. Nothing about the user.
///
/// Compared by identity: it is loaded once, and comparing thousands of
/// labels on every state change would be wasted work.
class MapDetails {
  /// Creates map details. [labels] come most important first.
  const MapDetails({
    required this.labels,
    required this.rivers,
    required this.lakes,
  });

  /// No details: the map shows country shapes only.
  static const empty = MapDetails(labels: [], rivers: [], lakes: []);

  /// Names, most important first: when two collide the first one wins.
  final List<MapLabel> labels;
  final List<MapLine> rivers;
  final List<MapArea> lakes;
}
