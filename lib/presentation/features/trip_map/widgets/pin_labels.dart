import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';

/// Which side of its photo a pin's name pill sits on.
enum PinLabelSide { right, left }

/// A pin to label: its screen position and name.
typedef PinToLabel = ({Offset at, String name});

/// A placed name pill: its side and its box on screen.
typedef PlacedLabel = ({PinLabelSide side, Rect rect});

/// Places each pin's name so names never cover another pin or name, and
/// cover as little of the route [legs] (screen polylines) as they can.
///
/// Earlier pins win. Each name tries six spots: beside its photo on the
/// right or left, level, higher or lower. It takes the free spot covering
/// the least leg length; on a tie, level spots come first, then the right
/// (or the left near the right edge, or opposite the previous name when
/// that pin is close). A name with no free spot gets
/// `null` (no name); the photo always stays.
List<PlacedLabel?> placePinLabels(
  List<PinToLabel> pins, {
  required Size screen,
  required TextStyle? style,
  required TextScaler scaler,
  double pinSize = MapSizes.pin,
  List<List<Offset>> legs = const [],
}) {
  final half = pinSize / 2;
  final photos = [
    for (final p in pins) Rect.fromCircle(center: p.at, radius: half),
  ];
  final placed = <PlacedLabel?>[];
  for (final (i, pin) in pins.indexed) {
    final size = _labelSize(pin.name, style, scaler);
    bool free(Rect r) =>
        r.left >= 0 &&
        r.right <= screen.width &&
        !placed.any((l) => l != null && l.rect.overlaps(r)) &&
        !photos.indexed.any((p) => p.$1 != i && p.$2.overlaps(r));

    final previous = i == 0 ? null : placed.last;
    final alternate =
        previous != null &&
        (pins[i - 1].at - pin.at).distance < MapSizes.pinAlternateDistance;
    final preferLeft = alternate
        ? previous.side == PinLabelSide.right
        : pin.at.dx > screen.width * MapSizes.pinLabelFlip;
    final sides = preferLeft
        ? const [PinLabelSide.left, PinLabelSide.right]
        : const [PinLabelSide.right, PinLabelSide.left];
    PlacedLabel? best;
    var bestCost = double.infinity;
    var order = 0;
    for (final lift in const [0.0, -1.0, 1.0]) {
      for (final side in sides) {
        final rect = _spot(pin.at, size, half, side, lift);
        final cost =
            _legLengthIn(rect.inflate(MapSizes.pinLabelLegClearance), legs) +
            order++ * MapSizes.pinLabelSpotCost;
        if (cost < bestCost && free(rect)) {
          best = (side: side, rect: rect);
          bestCost = cost;
        }
      }
    }
    placed.add(best);
  }
  return placed;
}

/// The pill beside a photo of radius [half] at [at], on [side], moved up
/// (lift -1) or down (lift 1) by [MapSizes.pinLabelLift] of the radius.
/// Its near end stays tucked under the photo's edge, measured at the
/// pill's side nearest the photo's middle.
Rect _spot(Offset at, Size size, double half, PinLabelSide side, double lift) {
  final dy = lift * half * MapSizes.pinLabelLift;
  final inner = math.max(0, dy.abs() - size.height / 2);
  final edge = math.sqrt(math.max(0, half * half - inner * inner));
  final reach = edge - MapSizes.pinLabelTuck;
  final top = at.dy + dy - size.height / 2;
  return side == PinLabelSide.right
      ? Offset(at.dx + reach, top) & size
      : Offset(at.dx - reach - size.width, top) & size;
}

/// Total length of [legs] inside [rect].
double _legLengthIn(Rect rect, List<List<Offset>> legs) {
  var total = 0.0;
  for (final line in legs) {
    for (var i = 0; i + 1 < line.length; i++) {
      total += _clippedLength(line[i], line[i + 1], rect);
    }
  }
  return total;
}

/// Length of segment [a]–[b] inside [r] (Liang–Barsky clipping).
double _clippedLength(Offset a, Offset b, Rect r) {
  final d = b - a;
  var t0 = 0.0, t1 = 1.0;
  for (final (p, q) in [
    (-d.dx, a.dx - r.left),
    (d.dx, r.right - a.dx),
    (-d.dy, a.dy - r.top),
    (d.dy, r.bottom - a.dy),
  ]) {
    if (p == 0) {
      if (q < 0) return 0;
    } else {
      final t = q / p;
      if (p < 0) {
        if (t > t1) return 0;
        if (t > t0) t0 = t;
      } else {
        if (t < t0) return 0;
        if (t < t1) t1 = t;
      }
    }
  }
  return (t1 - t0) * d.distance;
}

Size _labelSize(String name, TextStyle? style, TextScaler scaler) {
  final painter = TextPainter(
    text: TextSpan(text: name, style: style),
    textScaler: scaler,
    textDirection: TextDirection.ltr,
    maxLines: 1,
  )..layout();
  final size = Size(
    painter.width + MapSizes.pinLabelPadNear + MapSizes.pinLabelPadFar,
    painter.height + 2 * MapSizes.pinLabelPadV,
  );
  painter.dispose();
  return size;
}
