import 'dart:math' as math;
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

  /// The curve as a line.
  Path get path => Path()
    ..moveTo(from.dx, from.dy)
    ..quadraticBezierTo(control.dx, control.dy, to.dx, to.dy);

  /// A filled ribbon whose width grows from [startWidth] to [endWidth].
  Path ribbon(double startWidth, double endWidth) {
    const n = MapSizes.ribbonSegments;
    final left = <Offset>[], right = <Offset>[];
    for (var i = 0; i <= n; i++) {
      final t = i / n;
      final p = at(t);
      final d = directionAt(t);
      final half = (startWidth + (endWidth - startWidth) * t) / 2;
      final normal = Offset(-d.dy, d.dx) * half;
      left.add(p + normal);
      right.add(p - normal);
    }
    return Path()..addPolygon([...left, ...right.reversed], true);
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

  /// Values of t spaced [gap] apart along the curve, ends included.
  List<double> evenly(double gap) {
    const n = MapSizes.curveSamples;
    final lengths = <double>[0];
    var previous = from;
    for (var i = 1; i <= n; i++) {
      final p = at(i / n);
      lengths.add(lengths.last + (p - previous).distance);
      previous = p;
    }
    final total = lengths.last;
    if (total < gap) return const [0, 1];
    final count = (total / gap).round();
    final result = <double>[];
    var j = 0;
    for (var k = 0; k <= count; k++) {
      final target = total * k / count;
      while (j < n - 1 && lengths[j + 1] < target) {
        j++;
      }
      final span = lengths[j + 1] - lengths[j];
      final f = span == 0 ? 0.0 : (target - lengths[j]) / span;
      result.add(math.min(1, (j + f) / n));
    }
    return result;
  }
}
