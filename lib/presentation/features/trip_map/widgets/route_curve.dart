import 'dart:ui';

import 'package:travel_wrapped/core/constants/map_sizes.dart';

/// A leg drawn on screen: a quadratic curve from [from] to [to] that
/// always bends to the same side by [bend] × its length.
class RouteCurve {
  /// Creates the curve.
  RouteCurve(this.from, this.to, double bend)
    : control = Offset(
        (from.dx + to.dx) / 2 + (to.dy - from.dy) * bend,
        (from.dy + to.dy) / 2 - (to.dx - from.dx) * bend,
      );

  final Offset from, to, control;

  /// Screen curves of a route's legs between [points]: flights arc wide,
  /// road legs gently, each bending to the left of the way travelled, so
  /// a there-and-back pair bends apart. A leg already drawn the same way
  /// bends further out. [lanes] counts legs per direction, shared by
  /// every route of one paint.
  static List<RouteCurve> legs(
    List<Offset> points,
    List<bool> flights, {
    Map<(int, int, int, int), int>? lanes,
  }) {
    final counts = lanes ?? {};
    int snap(double v) => (v / MapSizes.repeatSnap).round();
    return [
      for (var j = 0; j + 1 < points.length; j++)
        () {
          final p = points[j], q = points[j + 1];
          final key = (snap(p.dx), snap(p.dy), snap(q.dx), snap(q.dy));
          final repeat = counts[key] ?? 0;
          counts[key] = repeat + 1;
          final bend = flights[j] ? MapSizes.flightCurve : MapSizes.roadCurve;
          return RouteCurve(p, q, bend + MapSizes.repeatCurve * repeat);
        }(),
    ];
  }

  /// Point at [t] (0..1).
  Offset at(double t) {
    final u = 1 - t;
    return from * (u * u) + control * (2 * u * t) + to * (t * t);
  }

  /// Unit direction of travel at [t].
  Offset directionAt(double t) {
    final d = (control - from) * (2 * (1 - t)) + (to - control) * (2 * t);
    final length = d.distance;
    return length == 0 ? const Offset(1, 0) : d / length;
  }

  /// A box that contains the whole curve.
  Rect get bounds => Rect.fromPoints(
    from,
    to,
  ).expandToInclude(Rect.fromPoints(control, control));

  /// Points along the curve: a straight leg needs only its ends.
  List<Offset> get polyline {
    if (control == (from + to) / 2) return [from, to];
    const n = MapSizes.ribbonSegments;
    return [for (var i = 0; i <= n; i++) at(i / n)];
  }

  /// The t where the curve leaves a circle of [radius] around its start
  /// ([fromStart]) or enters one around its end; 0 or 1 for no circle.
  /// Found in steps, then refined, so it moves smoothly with zoom.
  double cut(double radius, {required bool fromStart}) {
    if (radius <= 0) return fromStart ? 0 : 1;
    const n = MapSizes.curveCutSteps;
    final center = fromStart ? from : to;
    bool outside(double t) => (at(t) - center).distance >= radius;
    var inside = fromStart ? 0.0 : 1.0;
    for (var i = 1; i <= n; i++) {
      final t = fromStart ? i / n : 1 - i / n;
      if (!outside(t)) {
        inside = t;
        continue;
      }
      var out = t;
      for (var k = 0; k < MapSizes.curveCutRefine; k++) {
        final mid = (inside + out) / 2;
        if (outside(mid)) {
          out = mid;
        } else {
          inside = mid;
        }
      }
      return out;
    }
    return fromStart ? 1 : 0;
  }

  /// A curved arrow, drawn as one outline so its line and head always
  /// meet: a ribbon growing from [startWidth] to [endWidth], then a
  /// filled, swept-back head [headLength] long and [headWidth] wide,
  /// straight on from the ribbon's end, its tip [end] short of the curve's
  /// end. The head's barbs reach back by [notch]. `null` when the curve is
  /// too short for the head.
  Path? arrow({
    required double startWidth,
    required double endWidth,
    required double end,
    required double headLength,
    required double headWidth,
    required double notch,
  }) {
    final baseT = cut(end + headLength, fromStart: false);
    if (baseT <= 0) return null;
    final (left, right) = _edges(startWidth, endWidth, 0, baseT);
    final base = at(baseT);
    final d = directionAt(baseT);
    final n = Offset(-d.dy, d.dx) * (headWidth / 2);
    final back = base - d * notch;
    return Path()..addPolygon([
      ...left,
      back + n,
      base + d * headLength,
      back - n,
      ...right.reversed,
    ], true);
  }

  /// A filled ribbon from [t0] to [t1] whose width grows from
  /// [startWidth] to [endWidth].
  Path ribbon(
    double startWidth,
    double endWidth, {
    double t0 = 0,
    double t1 = 1,
  }) {
    final (left, right) = _edges(startWidth, endWidth, t0, t1);
    return Path()..addPolygon([...left, ...right.reversed], true);
  }

  /// Both edges of a ribbon from [t0] to [t1], from start to end.
  (List<Offset>, List<Offset>) _edges(
    double startWidth,
    double endWidth,
    double t0,
    double t1,
  ) {
    const n = MapSizes.ribbonSegments;
    final left = <Offset>[], right = <Offset>[];
    for (var i = 0; i <= n; i++) {
      final f = i / n;
      final t = t0 + (t1 - t0) * f;
      final p = at(t);
      final d = directionAt(t);
      final half = (startWidth + (endWidth - startWidth) * f) / 2;
      final normal = Offset(-d.dy, d.dx) * half;
      left.add(p + normal);
      right.add(p - normal);
    }
    return (left, right);
  }

  /// An open ">" pointing along the curve at [t], [size] from its tip.
  Path chevron(double t, double size) {
    final p = at(t);
    final d = directionAt(t) * size;
    final n = Offset(-d.dy, d.dx);
    return Path()
      ..moveTo(p.dx - d.dx - n.dx, p.dy - d.dy - n.dy)
      ..lineTo(p.dx + d.dx, p.dy + d.dy)
      ..lineTo(p.dx - d.dx + n.dx, p.dy - d.dy + n.dy);
  }
}
