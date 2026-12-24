import 'dart:convert';
import 'dart:typed_data';

import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';

/// Base map details as parsed from `assets/geo/map_details.json`, which
/// `tool/geo/build_map_details.py` builds from Natural Earth.
///
/// Not freezed/JSON: the file stores rows as compact arrays, and lines are
/// parsed straight into [Float64List]s in an isolate.
class MapDetailsModel {
  /// Creates a model.
  const MapDetailsModel({
    required this.labels,
    required this.rivers,
    required this.lakes,
  });

  /// Parses the bundled file. Heavy — run it with `Isolate.run`.
  factory MapDetailsModel.parse(String source) {
    final json = jsonDecode(source) as Map<String, dynamic>;
    final labels = [
      for (final row in _rows(json['countries']))
        _label(
          row[1],
          row[2],
          row[3],
          row[4],
          MapLabelKind.country,
          code: row[0],
        ),
      for (final row in _rows(json['cities']))
        _label(
          row[0],
          row[1],
          row[2],
          row[3],
          row[4] == 1 ? MapLabelKind.capital : MapLabelKind.city,
          nameRu: row.elementAtOrNull(5),
        ),
      for (final row in _rows(json['waters']))
        _label(row[0], row[1], row[2], row[3], switch (row[4]) {
          'o' => MapLabelKind.ocean,
          'l' => MapLabelKind.lake,
          _ => MapLabelKind.sea,
        }, nameRu: row.elementAtOrNull(5)),
    ]..sort(_byImportance);
    return MapDetailsModel(
      labels: labels,
      rivers: [
        for (final row in _rows(json['rivers']))
          MapLine(minZoom: _num(row[0]), points: _flat(row[1])),
      ],
      lakes: [
        for (final row in _rows(json['lakes']))
          MapArea(
            minZoom: _num(row[0]),
            rings: [for (final ring in row[1] as List<dynamic>) _flat(ring)],
          ),
      ],
    );
  }

  final List<MapLabel> labels;
  final List<MapLine> rivers;
  final List<MapArea> lakes;

  /// Earlier zoom first; at the same zoom, by kind order (oceans first).
  static int _byImportance(MapLabel a, MapLabel b) {
    final zoom = a.minZoom.compareTo(b.minZoom);
    return zoom != 0 ? zoom : a.kind.index.compareTo(b.kind.index);
  }

  static Iterable<List<dynamic>> _rows(Object? list) =>
      (list as List<dynamic>? ?? const []).cast<List<dynamic>>();

  static double _num(Object? v) => (v! as num).toDouble();

  static Float64List _flat(Object? list) =>
      Float64List.fromList([for (final v in list! as List<dynamic>) _num(v)]);

  static MapLabel _label(
    Object? name,
    Object? lon,
    Object? lat,
    Object? minZoom,
    MapLabelKind kind, {
    Object? code,
    Object? nameRu,
  }) => MapLabel(
    name: name! as String,
    point: GeoPoint(_num(lat), _num(lon)),
    minZoom: _num(minZoom),
    kind: kind,
    countryCode: code as String?,
    nameRu: nameRu as String?,
  );
}

/// Converts a [MapDetailsModel] into domain [MapDetails].
extension MapDetailsModelMapper on MapDetailsModel {
  MapDetails toEntity() =>
      MapDetails(labels: labels, rivers: rivers, lakes: lakes);
}
