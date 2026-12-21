import 'package:flutter_map/flutter_map.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/entities/journey_leg.dart';
import 'package:travel_wrapped/presentation/common/country_polygons.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/journey_palette.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/routes_painter.dart';

/// A [FlutterMap] child that draws every journey's legs and stops in
/// screen space, re-projected with the map camera on every move. With a
/// journey in focus, the others fade.
class TripRoutesLayer extends StatelessWidget {
  const TripRoutesLayer({
    super.key,
    required this.journeys,
    required this.palette,
    this.selectedId,
  });

  /// Journeys newest first.
  final List<Journey> journeys;
  final JourneyPalette palette;

  /// The journey in focus, if any.
  final String? selectedId;

  /// Line and stop scale for [zoom]: small when zoomed out, bigger in.
  static double scaleFor(double zoom) {
    final t =
        ((zoom - MapSizes.routeScaleFromZoom) /
                (MapSizes.routeScaleToZoom - MapSizes.routeScaleFromZoom))
            .clamp(0.0, 1.0);
    return MapSizes.routeScaleMin +
        (MapSizes.routeScaleMax - MapSizes.routeScaleMin) * t;
  }

  @override
  Widget build(BuildContext context) {
    final camera = MapCamera.of(context);
    final routes = [
      for (final journey in journeys.reversed)
        project(camera, journey, palette, selectedId),
    ];
    return IgnorePointer(
      child: SizedBox.expand(
        child: CustomPaint(
          painter: RoutesPainter(routes, scaleFor(camera.zoom)),
        ),
      ),
    );
  }

  /// [journey] on screen. With a journey in focus, the others are dim,
  /// and the one in focus keeps its arrows clear of its photo pins.
  static ScreenRoute project(
    MapCamera camera,
    Journey journey,
    JourneyPalette palette,
    String? selectedId,
  ) {
    final departure = journey.legs.firstOrNull?.isDeparture ?? false;
    final dim = selectedId != null && journey.id != selectedId;
    final focused = journey.id == selectedId;
    return ScreenRoute(
      points: [
        if (departure)
          camera.latLngToScreenOffset(journey.legs.first.from.latLng),
        for (final stop in journey.stops)
          camera.latLngToScreenOffset(stop.center.latLng),
      ],
      flights: [for (final leg in journey.legs) leg.kind == LegKind.flight],
      hasDeparture: departure,
      stopDays: [for (final stop in journey.stops) stop.dayCount],
      layovers: [for (final stop in journey.stops) stop.looksLikeLayover],
      colors: palette.of(journey),
      dim: dim,
      trim: focused ? MapSizes.focusPin / 2 : 0,
    );
  }
}
