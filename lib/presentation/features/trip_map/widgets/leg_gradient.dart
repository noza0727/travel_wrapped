import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/journey_palette.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/route_curve.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/routes_painter.dart';

/// Colors along one leg: tint → color across the journey (flights pulled
/// most of the way to the full color), and for the departure leg a fade
/// in from fully transparent at home.
class LegGradient {
  LegGradient(ScreenRoute route, int j) {
    final legs = route.points.length - 1;
    Color along(double fraction) {
      final c = JourneyPalette.along(route.colors, fraction);
      return route.flights[j]
          ? Color.lerp(c, route.colors.color, MapSizes.flightColorStrength)!
          : c;
    }

    final c1 = along(j / legs);
    final c2 = along((j + 1) / legs);
    if (route.hasDeparture && j == 0) {
      colors = [
        c1.withValues(alpha: 0),
        c1.withValues(alpha: c1.a * MapSizes.departureOpacity),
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
