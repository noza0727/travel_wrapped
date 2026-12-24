import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';

/// The Earth at night: a dark globe with faint lights along the coasts and
/// a bright light on every place in [lights]. It turns into place, centred
/// on those places, as [growth] goes from 0 to 1.
class RecapNightGlobe extends StatelessWidget {
  const RecapNightGlobe({
    super.key,
    required this.outlines,
    required this.visitedCodes,
    required this.lights,
    required this.growth,
  });

  final List<CountryOutline> outlines;
  final Set<String> visitedCodes;
  final List<GeoPoint> lights;
  final double growth;

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: _GlobePainter(
      outlines: outlines,
      visitedCodes: visitedCodes,
      lights: lights,
      growth: growth,
    ),
  );
}

class _GlobePainter extends CustomPainter {
  _GlobePainter({
    required this.outlines,
    required this.visitedCodes,
    required this.lights,
    required this.growth,
  }) : _center = _centerOf(lights);

  final List<CountryOutline> outlines;
  final Set<String> visitedCodes;
  final List<GeoPoint> lights;
  final double growth;
  final GeoPoint _center;

  static const _rad = math.pi / 180;

  /// The middle of [points]: mean longitude around the circle, mean
  /// latitude kept to a gentle tilt.
  static GeoPoint _centerOf(List<GeoPoint> points) {
    if (points.isEmpty) return const GeoPoint(20, 20);
    var sin = 0.0, cos = 0.0, lat = 0.0;
    for (final p in points) {
      sin += math.sin(p.longitude * _rad);
      cos += math.cos(p.longitude * _rad);
      lat += p.latitude;
    }
    const tilt = RecapSizes.globeMaxTilt;
    return GeoPoint(
      (lat / points.length).clamp(-tilt, tilt),
      math.atan2(sin, cos) / _rad,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.shortestSide / 2;
    final middle = size.center(Offset.zero);
    final disc = Rect.fromCircle(center: middle, radius: radius);
    final project = _Projection(
      middle,
      radius,
      _center.latitude * _rad,
      (_center.longitude - RecapSizes.globeSpin * (1 - growth)) * _rad,
    );

    canvas
      ..drawCircle(
        middle,
        radius,
        Paint()
          ..color = AppColors.recapGlobeHalo
          ..maskFilter = const MaskFilter.blur(
            BlurStyle.outer,
            RecapSizes.globeGlowBlur,
          ),
      )
      ..drawCircle(
        middle,
        radius,
        Paint()
          ..shader = const RadialGradient(
            center: Alignment(-0.3, -0.35),
            colors: [AppColors.recapGlobeSea, AppColors.recapGlobeSeaEdge],
          ).createShader(disc),
      )
      ..save()
      ..clipPath(Path()..addOval(disc));
    _paintLand(canvas, project);
    _paintCities(canvas, project);
    canvas
      ..drawCircle(
        middle,
        radius,
        Paint()
          ..shader = const RadialGradient(
            center: Alignment(-0.45, -0.5),
            radius: 0.8,
            colors: [AppColors.recapGlobeShine, Colors.transparent],
          ).createShader(disc),
      )
      ..restore();
  }

  void _paintLand(Canvas canvas, _Projection project) {
    final land = Path();
    final visited = Path();
    final dots = <double>[];
    for (final outline in outlines) {
      if (!project.mayShow(outline.box)) continue;
      final path = visitedCodes.contains(outline.country.code) ? visited : land;
      for (final polygon in outline.polygons) {
        final ring = polygon.first;
        for (var i = 0; i < ring.length; i += 2) {
          final (point, front) = project(ring[i], ring[i + 1]);
          if (i == 0) {
            path.moveTo(point.dx, point.dy);
          } else {
            path.lineTo(point.dx, point.dy);
          }
          if (front && (i ~/ 2) % RecapSizes.ambientEvery == 0) {
            dots.addAll([point.dx, point.dy]);
          }
        }
        path.close();
      }
    }
    final border = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = RecapSizes.globeBorder
      ..color = AppColors.recapGlobeBorder;
    canvas
      ..drawPath(land, Paint()..color = AppColors.recapGlobeLand)
      ..drawPath(visited, Paint()..color = AppColors.recapGlobeVisited)
      ..drawPath(land, border)
      ..drawPath(visited, border)
      ..drawRawPoints(
        ui.PointMode.points,
        Float32List.fromList(dots),
        Paint()
          ..color = AppColors.recapAmbientLight
          ..strokeWidth = RecapSizes.ambientLight
          ..strokeCap = StrokeCap.round,
      );
  }

  /// Visited places light up one after another while the globe turns.
  void _paintCities(Canvas canvas, _Projection project) {
    final glow = Paint()
      ..color = AppColors.recapCityGlow
      ..maskFilter = const MaskFilter.blur(
        BlurStyle.normal,
        RecapSizes.cityGlowBlur,
      );
    final core = Paint()..color = AppColors.recapCityCore;
    for (final (i, light) in lights.indexed) {
      final start = i / lights.length * 0.6;
      final shown = ((growth - start) / 0.4).clamp(0.0, 1.0);
      final (point, front) = project(light.longitude, light.latitude);
      if (shown == 0 || !front) continue;
      canvas
        ..drawCircle(point, RecapSizes.cityGlow * shown, glow)
        ..drawCircle(point, RecapSizes.cityCore * shown, core);
    }
  }

  @override
  bool shouldRepaint(_GlobePainter old) =>
      old.growth != growth ||
      old.outlines != outlines ||
      old.lights != lights ||
      old.visitedCodes != visitedCodes;
}

/// Orthographic projection: the globe as seen from space above [lat0],
/// [lon0] (radians).
class _Projection {
  _Projection(this.middle, this.radius, double lat0, this.lon0)
    : _sinLat0 = math.sin(lat0),
      _cosLat0 = math.cos(lat0);

  final Offset middle;
  final double radius;
  final double lon0;
  final double _sinLat0;
  final double _cosLat0;

  /// Where [lon], [lat] (degrees) lands, and whether it is on the near
  /// side. Far-side points are pulled onto the rim so land shapes stay
  /// closed.
  (Offset, bool) call(double lon, double lat) {
    final phi = lat * _GlobePainter._rad;
    final dLon = lon * _GlobePainter._rad - lon0;
    final cosPhi = math.cos(phi);
    var x = cosPhi * math.sin(dLon);
    var y = _cosLat0 * math.sin(phi) - _sinLat0 * cosPhi * math.cos(dLon);
    final front = _sinLat0 * math.sin(phi) + _cosLat0 * cosPhi * math.cos(dLon);
    if (front < 0) {
      final length = math.sqrt(x * x + y * y);
      if (length > 0) {
        x /= length;
        y /= length;
      }
    }
    return (middle + Offset(x, -y) * radius, front >= 0);
  }

  /// False when the whole `[minLon, minLat, maxLon, maxLat]` box is on the
  /// far side, so its country can be skipped.
  bool mayShow(Float64List box) {
    for (final lon in [box[0], (box[0] + box[2]) / 2, box[2]]) {
      for (final lat in [box[1], (box[1] + box[3]) / 2, box[3]]) {
        if (call(lon, lat).$2) return true;
      }
    }
    return false;
  }
}
