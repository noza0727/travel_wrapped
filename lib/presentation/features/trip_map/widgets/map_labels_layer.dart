import 'package:flutter_map/flutter_map.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';
import 'package:travel_wrapped/presentation/common/country_polygons.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/map_label_placement.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/map_label_styles.dart';

/// A [FlutterMap] child that writes country, city, sea and lake names on
/// the base map, more as you zoom in, never overlapping. Visited countries
/// are written bolder. Purely decorative: taps go through.
class MapLabelsLayer extends StatefulWidget {
  const MapLabelsLayer({
    super.key,
    required this.labels,
    required this.visitedCodes,
    this.pins = const [],
    this.pinRadius = 0,
  });

  /// Names, most important first.
  final List<MapLabel> labels;
  final Set<String> visitedCodes;

  /// Where the user's photo pins stand, and how far around them names
  /// are left out, so the map's own names never hide under them.
  final List<GeoPoint> pins;
  final double pinRadius;

  @override
  State<MapLabelsLayer> createState() => _MapLabelsLayerState();
}

class _MapLabelsLayerState extends State<MapLabelsLayer> {
  /// Laid-out names, kept while the map moves. Cleared when the text
  /// size or the language changes, or when it grows past [_maxCached].
  final _texts = <(MapLabel, bool), LabelText>{};
  static const _maxCached = 1500;
  MapLabelStyles? _styles;

  @override
  void didUpdateWidget(MapLabelsLayer old) {
    super.didUpdateWidget(old);
    if (old.visitedCodes != widget.visitedCodes) _clear();
  }

  @override
  void dispose() {
    _clear();
    super.dispose();
  }

  void _clear() {
    for (final t in _texts.values) {
      t.dispose();
    }
    _texts.clear();
  }

  LabelText _text(MapLabel label) {
    final visited = widget.visitedCodes.contains(label.countryCode);
    return _texts[(label, visited)] ??= _styles!.layout(
      label,
      visited: visited,
    );
  }

  @override
  Widget build(BuildContext context) {
    final camera = MapCamera.of(context);
    final scaler = MediaQuery.textScalerOf(context);
    final l10n = context.l10n;
    if (_styles?.scaler != scaler ||
        _styles?.l10n != l10n ||
        _texts.length > _maxCached) {
      _clear();
      _styles = MapLabelStyles(Theme.of(context).textTheme, scaler, l10n);
    }
    final placed = placeMapLabels(
      labels: widget.labels,
      zoom: camera.zoom,
      screen: camera.size,
      project: (l) => camera.latLngToScreenOffset(l.point.latLng),
      measure: (l) => _text(l).size,
      blocked: [
        for (final p in widget.pins)
          Rect.fromCircle(
            center: camera.latLngToScreenOffset(p.latLng),
            radius: widget.pinRadius,
          ),
      ],
    );
    return IgnorePointer(
      child: SizedBox.expand(
        child: CustomPaint(painter: _LabelsPainter(placed, _text)),
      ),
    );
  }
}

class _LabelsPainter extends CustomPainter {
  _LabelsPainter(this.placed, this.textOf);

  final List<PlacedMapLabel> placed;
  final LabelText Function(MapLabel label) textOf;

  static final _dot = Paint()..color = AppColors.mapCityDot;
  static final _dotCenter = Paint()..color = AppColors.mapLand;

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in placed) {
      if (p.label.kind == MapLabelKind.capital) {
        canvas
          ..drawCircle(p.at, MapSizes.capitalDot, _dot)
          ..drawCircle(p.at, MapSizes.capitalDotCenter, _dotCenter);
      } else if (p.label.kind == MapLabelKind.city) {
        canvas.drawCircle(p.at, MapSizes.cityDot, _dot);
      }
      textOf(p.label).paint(canvas, p.rect.topLeft);
    }
  }

  @override
  bool shouldRepaint(_LabelsPainter old) => old.placed != placed;
}
