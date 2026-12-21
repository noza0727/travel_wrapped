import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';

/// A name that made it onto the map: [at] is its point on screen, [rect]
/// where its text goes.
typedef PlacedMapLabel = ({MapLabel label, Offset at, Rect rect});

/// Whether [kind] is drawn as a dot with its name beside it.
bool isCityKind(MapLabelKind kind) =>
    kind == MapLabelKind.city || kind == MapLabelKind.capital;

/// Picks the names to draw at [zoom], most important first, leaving out
/// any that would come within [MapSizes.labelGap] of one already placed.
///
/// [labels] come sorted by zoom, so the walk stops at the first name that
/// shows only deeper in. [project] gives a label's point on screen and
/// [measure] its text size; text is measured only for names on screen.
/// A city's name goes right of its dot, or left when the right is taken.
/// Nothing goes on [blocked] areas (e.g. the user's photo pins).
List<PlacedMapLabel> placeMapLabels({
  required List<MapLabel> labels,
  required double zoom,
  required Size screen,
  required Offset Function(MapLabel label) project,
  required Size Function(MapLabel label) measure,
  List<Rect> blocked = const [],
}) {
  final placed = <PlacedMapLabel>[];
  final taken = [...blocked];
  final view = Offset.zero & screen;
  bool free(Rect r) => !taken.any((t) => t.overlaps(r));

  for (final label in labels) {
    if (label.minZoom > zoom + MapSizes.labelZoomBoost) break;
    final at = project(label);
    if (!view.contains(at)) continue;
    final size = measure(label);
    final centered = Rect.fromCenter(
      center: at,
      width: size.width,
      height: size.height,
    );
    final options = isCityKind(label.kind)
        ? _besideDot(at, size, label.kind)
        : [(centered, centered)];
    for (final (text, area) in options) {
      final padded = area.inflate(MapSizes.labelGap / 2);
      if (!free(padded)) continue;
      taken.add(padded);
      placed.add((label: label, at: at, rect: text));
      break;
    }
  }
  return placed;
}

/// Text right of the dot, then left; each with the area it covers,
/// dot included.
List<(Rect, Rect)> _besideDot(Offset at, Size size, MapLabelKind kind) {
  final dot = kind == MapLabelKind.capital
      ? MapSizes.capitalDot
      : MapSizes.cityDot;
  final reach = dot + MapSizes.cityLabelGap;
  final top = at.dy - size.height / 2;
  final right = Rect.fromLTWH(at.dx + reach, top, size.width, size.height);
  final left = Rect.fromLTWH(
    at.dx - reach - size.width,
    top,
    size.width,
    size.height,
  );
  final dotRect = Rect.fromCircle(center: at, radius: dot);
  return [
    (right, right.expandToInclude(dotRect)),
    (left, left.expandToInclude(dotRect)),
  ];
}
