import 'dart:typed_data';

import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';

/// [FlutterMap] children that draw lakes in the water color and rivers
/// as thin blue lines; smaller rivers join as you zoom in.
class MapWaterLayers extends StatefulWidget {
  const MapWaterLayers({super.key, required this.details});

  final MapDetails details;

  @override
  State<MapWaterLayers> createState() => _MapWaterLayersState();
}

class _MapWaterLayersState extends State<MapWaterLayers> {
  late List<Polygon> _lakes;
  late List<(double, Polyline)> _rivers;

  /// Rivers shown per whole zoom step, so the list is rebuilt only when
  /// the zoom crosses a step.
  final _riversAt = <int, List<Polyline>>{};

  @override
  void initState() {
    super.initState();
    _build();
  }

  @override
  void didUpdateWidget(MapWaterLayers old) {
    super.didUpdateWidget(old);
    if (old.details != widget.details) _build();
  }

  void _build() {
    _riversAt.clear();
    _lakes = [
      for (final lake in widget.details.lakes)
        if (lake.rings.isNotEmpty)
          Polygon(
            points: _points(lake.rings.first),
            holePointsList: [for (final h in lake.rings.skip(1)) _points(h)],
            color: AppColors.mapWater,
          ),
    ];
    _rivers = [
      for (final river in widget.details.rivers)
        (
          river.minZoom,
          Polyline(
            points: _points(river.points),
            color: AppColors.mapRiver,
            strokeWidth: MapSizes.riverWidth,
          ),
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final step = (MapCamera.of(context).zoom + MapSizes.labelZoomBoost).floor();
    final rivers = _riversAt[step] ??= [
      for (final (minZoom, line) in _rivers)
        if (minZoom <= step) line,
    ];
    return Stack(
      children: [
        PolygonLayer(polygons: _lakes),
        PolylineLayer(polylines: rivers),
      ],
    );
  }

  static List<LatLng> _points(Float64List flat) => [
    for (var i = 0; i + 1 < flat.length; i += 2) LatLng(flat[i + 1], flat[i]),
  ];
}
