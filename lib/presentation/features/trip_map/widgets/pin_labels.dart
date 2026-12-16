import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';

/// Where a pin's name pill sits, if anywhere.
enum PinLabelSide { right, left, none }

/// A pin to label: its screen position and name.
typedef PinToLabel = ({Offset at, String name});

/// Picks a side for each pin's name so names never cover another pin or
/// name. Earlier pins win; a pin prefers the right unless it is near the
/// right edge, tries the other side next, and loses its name if neither
/// side is free. The photo always stays.
List<PinLabelSide> placePinLabels(
  List<PinToLabel> pins, {
  required Size screen,
  required TextStyle? style,
  required TextScaler scaler,
}) {
  const half = MapSizes.pin / 2;
  const reach = half - MapSizes.pinLabelTuck;
  final photos = [
    for (final p in pins) Rect.fromCircle(center: p.at, radius: half),
  ];
  final labels = <Rect>[];
  final sides = <PinLabelSide>[];
  for (final (i, pin) in pins.indexed) {
    final size = _labelSize(pin.name, style, scaler);
    final top = pin.at.dy - size.height / 2;
    bool free(Rect r) =>
        r.left >= 0 &&
        r.right <= screen.width &&
        !labels.any(r.overlaps) &&
        !photos.indexed.any((p) => p.$1 != i && p.$2.overlaps(r));

    final right = Offset(pin.at.dx + reach, top) & size;
    final left = Offset(pin.at.dx - reach - size.width, top) & size;
    final preferLeft = pin.at.dx > screen.width * MapSizes.pinLabelFlip;
    final tries = preferLeft
        ? [(PinLabelSide.left, left), (PinLabelSide.right, right)]
        : [(PinLabelSide.right, right), (PinLabelSide.left, left)];
    final pick = tries.where((t) => free(t.$2)).firstOrNull;
    if (pick != null) labels.add(pick.$2);
    sides.add(pick?.$1 ?? PinLabelSide.none);
  }
  return sides;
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
