import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/journey_palette.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/route_curve.dart';

/// One journey projected to screen, ready to paint.
class ScreenRoute {
  /// Creates a projected route.
  const ScreenRoute({
    required this.points,
    required this.flights,
    required this.hasDeparture,
    required this.stopDays,
    required this.layovers,
    required this.colors,
  });

  /// The departure start (when [hasDeparture]) followed by every stop.
  final List<Offset> points;

  /// Whether each leg is a flight; one entry per pair of [points].
  final List<bool> flights;

  /// Whether the first leg leaves home and must fade in.
  final bool hasDeparture;

  /// Days and layover flags of each stop, in order.
  final List<int> stopDays;
  final List<bool> layovers;
  final JourneyColors colors;
}

/// Paints every route's legs, then every route's stops on top.
class RoutesPainter extends CustomPainter {
  /// Creates the painter; [scale] grows lines and stops with zoom.
  RoutesPainter(this.routes, this.scale);

  /// Routes oldest first, so newer ones paint on top.
  final List<ScreenRoute> routes;
  final double scale;

  /// What is drawn: the screen plus a margin for widths and shadows.
  late Rect _visible;

  @override
  void paint(Canvas canvas, Size size) {
    // Zoomed in, legs can run tens of thousands of pixels off-screen; keep
    // every draw (and any offscreen texture the GPU makes) to the screen.
    final screen = Offset.zero & size;
    _visible = screen.inflate(MapSizes.offscreenMargin);
    canvas.clipRect(screen);
    final repeats = <(int, int, int, int), int>{};
    for (final route in routes) {
      for (var j = 0; j + 1 < route.points.length; j++) {
        _paintLeg(canvas, route, j, repeats);
      }
    }
    for (final route in routes) {
      _paintStops(canvas, route);
    }
  }

  void _paintLeg(
    Canvas canvas,
    ScreenRoute route,
    int j,
    Map<(int, int, int, int), int> repeats,
  ) {
    final p = route.points[j], q = route.points[j + 1];
    int snap(double v) => (v / MapSizes.repeatSnap).round();
    final key = (snap(p.dx), snap(p.dy), snap(q.dx), snap(q.dy));
    final repeat = repeats[key] ?? 0;
    repeats[key] = repeat + 1;
    final flight = route.flights[j];
    final bend =
        (flight ? MapSizes.flightCurve : MapSizes.roadCurve) +
        MapSizes.repeatCurve * repeat;
    final curve = RouteCurve(p, q, bend);
    if (!_visible.overlaps(curve.bounds)) return;
    final gradient = _LegGradient(route, j);
    if (flight) {
      _paintRibbon(canvas, curve, gradient);
    } else {
      _paintBeads(canvas, curve, gradient);
    }
  }

  void _paintRibbon(Canvas canvas, RouteCurve curve, _LegGradient gradient) {
    final ribbon = curve.ribbon(
      MapSizes.flightWidthStart * scale,
      MapSizes.flightWidthEnd * scale,
    );
    final bounds = ribbon.getBounds();
    // A blur renders the whole path offscreen; on a very long leg that
    // texture is bigger than the GPU allows, so those get a plain shadow.
    final soft = bounds.longestSide <= MapSizes.maxBlurredRibbon;
    canvas
      ..drawPath(
        ribbon.shift(Offset(0, MapSizes.ribbonShadowY * scale)),
        Paint()
          ..shader = gradient.shader(curve, AppColors.routeShadow)
          ..maskFilter = soft
              ? MaskFilter.blur(
                  BlurStyle.normal,
                  MapSizes.ribbonShadowBlur * scale,
                )
              : null,
      )
      ..drawPath(ribbon, Paint()..shader = gradient.shader(curve))
      ..drawPath(
        curve.chevron(MapSizes.chevronAt, MapSizes.chevronSize * scale),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = MapSizes.chevronStroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..color = AppColors.routeWhite.withValues(
            alpha: gradient.at(MapSizes.chevronAt).a,
          ),
      );
  }

  void _paintBeads(Canvas canvas, RouteCurve curve, _LegGradient gradient) {
    final ts = curve.evenly(MapSizes.roadDotGap * scale);
    final under = Paint(), bead = Paint();
    for (final t in ts) {
      final color = gradient.at(t);
      final p = curve.at(t);
      if (!_visible.contains(p)) continue;
      under.color = AppColors.routeWhite.withValues(alpha: color.a);
      bead.color = color;
      canvas
        ..drawCircle(p, MapSizes.roadDotUnder / 2 * scale, under)
        ..drawCircle(p, MapSizes.roadDot / 2 * scale, bead);
    }
  }

  void _paintStops(Canvas canvas, ScreenRoute route) {
    final first = route.hasDeparture ? 1 : 0;
    final legs = route.points.length - 1;
    final last = route.points.length - 1;
    for (var j = first; j < route.points.length; j++) {
      final p = route.points[j];
      final color = JourneyPalette.along(
        route.colors,
        legs == 0 ? 1 : j / legs,
      );
      if (route.layovers[j - first]) {
        canvas.drawCircle(
          p,
          MapSizes.layoverDot * scale,
          Paint()..color = color,
        );
        continue;
      }
      final days = math.min(route.stopDays[j - first], MapSizes.stopMaxDays);
      final r =
          (MapSizes.stopRadius + MapSizes.stopRadiusPerDay * days) * scale +
          (j == last ? MapSizes.lastStopExtra * scale : 0);
      canvas
        ..drawCircle(
          p + Offset(0, MapSizes.stopShadowY * scale),
          r,
          Paint()
            ..color = AppColors.stopShadow
            ..maskFilter = MaskFilter.blur(
              BlurStyle.normal,
              MapSizes.stopShadowBlur * scale,
            ),
        )
        ..drawCircle(p, r, Paint()..color = AppColors.routeWhite)
        ..drawCircle(p, r - MapSizes.stopRing * scale, Paint()..color = color);
      if (j == last) {
        canvas.drawCircle(
          p,
          r * MapSizes.lastStopCenter,
          Paint()..color = AppColors.routeWhite,
        );
      }
    }
  }

  @override
  bool shouldRepaint(RoutesPainter old) =>
      old.routes != routes || old.scale != scale;
}

/// Colors along one leg: tint → color across the journey, and for the
/// departure leg a fade in from fully transparent at home.
class _LegGradient {
  _LegGradient(ScreenRoute route, int j) {
    final legs = route.points.length - 1;
    final c1 = JourneyPalette.along(route.colors, j / legs);
    final c2 = JourneyPalette.along(route.colors, (j + 1) / legs);
    if (route.hasDeparture && j == 0) {
      colors = [
        c1.withValues(alpha: 0),
        c1.withValues(alpha: MapSizes.departureOpacity),
        c2,
      ];
      stops = const [0, MapSizes.departureFadeTo, 1];
    } else {
      colors = [c1, Color.lerp(c1, c2, MapSizes.legGradientMiddle)!, c2];
      stops = const [0, MapSizes.legGradientMiddle, 1];
    }
  }

  late final List<Color> colors;
  late final List<double> stops;

  /// Color at [t] along the leg.
  Color at(double t) {
    for (var i = 1; i < stops.length; i++) {
      if (t <= stops[i]) {
        final f = (t - stops[i - 1]) / (stops[i] - stops[i - 1]);
        return Color.lerp(colors[i - 1], colors[i], f)!;
      }
    }
    return colors.last;
  }

  /// Linear shader from the leg's start to its end; with [tint], the same
  /// fade in [tint] (used for the shadow).
  Shader shader(RouteCurve curve, [Color? tint]) =>
      ui.Gradient.linear(curve.from, curve.to, [
        for (final c in colors)
          tint == null ? c : tint.withValues(alpha: tint.a * c.a),
      ], stops);
}
