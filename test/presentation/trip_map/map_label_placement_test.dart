import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/map_label_placement.dart';

/// A label whose screen position is its point: x = longitude, y = latitude.
MapLabel _label(
  String name,
  double x,
  double y, {
  double minZoom = 1,
  MapLabelKind kind = MapLabelKind.country,
}) => MapLabel(name: name, point: GeoPoint(y, x), minZoom: minZoom, kind: kind);

List<String> _place(List<MapLabel> labels, {double zoom = 3}) => [
  for (final p in placeMapLabels(
    labels: labels,
    zoom: zoom,
    screen: const Size(400, 800),
    project: (l) => Offset(l.point.longitude, l.point.latitude),
    measure: (_) => const Size(60, 14),
  ))
    p.label.name,
];

void main() {
  test('an earlier name wins over one that would overlap it', () {
    expect(_place([_label('A', 100, 100), _label('B', 120, 104)]), ['A']);
  });

  test('names far apart both show', () {
    expect(_place([_label('A', 100, 100), _label('B', 300, 300)]), ['A', 'B']);
  });

  test('names for deeper zooms and off-screen names are left out', () {
    const deeper = 3 + MapSizes.labelZoomBoost + 1;
    expect(
      _place([
        _label('A', 100, 100),
        _label('Off', -50, 100),
        _label('Deep', 300, 300, minZoom: deeper),
      ]),
      ['A'],
    );
  });

  test('a city name moves left of its dot when the right is taken', () {
    final placed = placeMapLabels(
      labels: [
        _label('Right', 200, 100),
        _label('City', 140, 100, kind: MapLabelKind.city),
      ],
      zoom: 3,
      screen: const Size(400, 800),
      project: (l) => Offset(l.point.longitude, l.point.latitude),
      measure: (_) => const Size(60, 14),
    );
    final city = placed.last;
    expect(city.label.name, 'City');
    expect(city.rect.right, lessThan(140));
  });
}
