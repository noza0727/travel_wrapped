import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/journey_palette.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/leg_gradient.dart';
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
    this.dim = false,
    this.trim = 0,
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

  /// Drawn faded under the others, while another trip is in focus.
  final bool dim;

  /// Radius of the photo pin over each place (0 for no pins): legs run
  /// into the pins, and a road leg's arrow ends at the photo's edge.
  final double trim;

  /// Radius of the photo over point [i]: [trim] at places, 0 at home and
  /// layovers (no pin there).
  double trimAt(int i) {
    final stop = hasDeparture ? i - 1 : i;
    if (stop < 0 || layovers[stop]) return 0;
    return trim;
  }
}

/// Paints faded routes (trips out of focus) first, then every other
/// route's legs, then their stops on top.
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
    // Trips out of focus keep their look, faded as one layer under the
    // trip in focus.
    final faded = [
      for (final r in routes)
        if (r.dim) r,
    ];
    if (faded.isNotEmpty) {
      canvas.saveLayer(
        screen,
        Paint()
          ..color = AppColors.routeWhite.withValues(
            alpha: MapSizes.fadedOpacity,
          ),
      );
      _paintRoutes(canvas, faded);
      canvas.restore();
    }
    _paintRoutes(canvas, [
      for (final r in routes)
        if (!r.dim) r,
    ]);
  }

  /// Legs of [routes], then their stops on top.
  void _paintRoutes(Canvas canvas, List<ScreenRoute> routes) {
    final lanes = <(int, int, int, int), int>{};
    for (final route in routes) {
      final curves = RouteCurve.legs(route.points, route.flights, lanes: lanes);
      for (final (j, curve) in curves.indexed) {
        if (!_visible.overlaps(curve.bounds)) continue;
        final gradient = LegGradient(route, j);
        if (route.flights[j]) {
          _paintRibbon(canvas, curve, gradient);
        } else {
          // The arrow ends just short of what covers the next point: its
          // photo in an open trip, else its stop dot.
          final end = _endRadius(route, j + 1) + MapSizes.arrowGap * scale;
          _paintRoad(canvas, curve, gradient, end);
        }
      }
    }
    for (final route in routes) {
      _paintStops(canvas, route);
    }
  }

  void _paintRibbon(Canvas canvas, RouteCurve curve, LegGradient gradient) {
    final ribbon = curve.ribbon(
      MapSizes.flightWidthStart * scale,
      MapSizes.flightWidthEnd * scale,
    );
    final bounds = ribbon.getBounds();
    // A blur renders the whole path offscreen; on a very long leg that
    // texture is bigger than the GPU allows, so those get a plain shadow.
    final soft = bounds.longestSide <= MapSizes.maxBlurredRibbon;
    final size = MapSizes.chevronSize * scale;
    const chevronAt = MapSizes.chevronAt;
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
        curve.chevron(chevronAt, size),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = MapSizes.chevronStroke
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round
          ..color = AppColors.routeWhite.withValues(
            alpha: gradient.at(chevronAt).a,
          ),
      );
  }

  /// A road leg: a curved arrow growing from thin to thick, its head's
  /// tip [end] short of the next point, over a soft shadow. Too short
  /// for a head, it is drawn as a plain tapering ribbon.
  void _paintRoad(
    Canvas canvas,
    RouteCurve curve,
    LegGradient gradient,
    double end,
  ) {
    final start = MapSizes.roadWidthStart * scale;
    final width = MapSizes.roadWidthEnd * scale;
    final shape =
        curve.arrow(
          startWidth: start,
          endWidth: width,
          end: end,
          headLength: MapSizes.roadHeadLength * scale,
          headWidth: MapSizes.roadHeadWidth * scale,
          notch: MapSizes.roadHeadNotch * scale,
        ) ??
        curve.ribbon(start, width);
    canvas
      ..drawPath(
        shape.shift(Offset(0, MapSizes.ribbonShadowY * scale)),
        Paint()
          ..shader = gradient.shader(curve, AppColors.routeShadow)
          ..maskFilter = MaskFilter.blur(
            BlurStyle.normal,
            MapSizes.ribbonShadowBlur * scale,
          ),
      )
      ..drawPath(shape, Paint()..shader = gradient.shader(curve));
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
      final r = _stopRadius(route, j);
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

  /// Radius of the dot drawn at point [i] (not called for home).
  double _stopRadius(ScreenRoute route, int i) {
    final stop = route.hasDeparture ? i - 1 : i;
    if (route.layovers[stop]) return MapSizes.layoverDot * scale;
    final days = math.min(route.stopDays[stop], MapSizes.stopMaxDays);
    final last = i == route.points.length - 1;
    return (MapSizes.stopRadius +
            MapSizes.stopRadiusPerDay * days +
            (last ? MapSizes.lastStopExtra : 0)) *
        scale;
  }

  /// What covers point [i]: its photo pin in an open trip, else its dot;
  /// nothing at home.
  double _endRadius(ScreenRoute route, int i) {
    if (route.hasDeparture && i == 0) return 0;
    final photo = route.trimAt(i);
    return photo > 0 ? photo : _stopRadius(route, i);
  }

  @override
  bool shouldRepaint(RoutesPainter old) =>
      old.routes != routes || old.scale != scale;
}
