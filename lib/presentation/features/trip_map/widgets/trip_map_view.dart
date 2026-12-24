import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/entities/journey_stop.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';
import 'package:travel_wrapped/presentation/common/country_polygons.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/home_marker_layer.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/journey_palette.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/map_labels_layer.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/map_water_layers.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/trip_pins_layer.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/trip_routes_layer.dart';

/// The Map tab's map: bundled country shapes with names, rivers and lakes
/// (no tiles), home, every trip's route and photo pins, fitted above the
/// sheet. The camera flies to the trip in focus (or to all trips) and
/// brings a hidden or merged picked place into view. Tapping a stop dot
/// opens its trip, or picks it within the trip in focus; tapping empty
/// map clears the picked place.
class TripMapView extends StatefulWidget {
  const TripMapView({
    super.key,
    required this.journeys,
    required this.home,
    required this.selected,
    required this.place,
    required this.outlines,
    required this.details,
    required this.visitedCodes,
    required this.palette,
    required this.thumbnails,
    required this.placeNames,
    required this.bottomInset,
    required this.onPinsVisible,
    required this.onSelect,
    required this.onPlace,
    this.onEmptyTap,
  });

  /// Journeys newest first.
  final List<Journey> journeys;

  /// Home, marked with a 🏠; `null` without a home.
  final GeoPoint? home;

  /// The journey in focus, if any.
  final Journey? selected;

  /// The picked place of the trip in focus, if any.
  final JourneyStop? place;
  final List<CountryOutline> outlines;

  /// Names, rivers and lakes on top of the country shapes.
  final MapDetails details;
  final Set<String> visitedCodes;
  final JourneyPalette palette;
  final Map<String, Uint8List> thumbnails;
  final Map<GeoPoint, String> placeNames;

  /// Height covered by the sheet at the bottom; trips are fitted above it.
  final double bottomInset;
  final ValueChanged<VisiblePins> onPinsVisible;

  /// Called with a journey's ID when its pin is tapped.
  final ValueChanged<String> onSelect;

  /// Called with a place of the trip in focus when it is tapped, or with
  /// `null` when empty map is tapped.
  final ValueChanged<JourneyStop?> onPlace;

  /// A tap on the map away from every pin, e.g. to shrink the sheet.
  final VoidCallback? onEmptyTap;

  @override
  State<TripMapView> createState() => _TripMapViewState();
}

class _TripMapViewState extends State<TripMapView>
    with SingleTickerProviderStateMixin {
  late List<Polygon> _land;
  final _map = MapController();
  late final _flight = AnimationController(
    vsync: this,
    duration: MapSizes.flyDuration,
  );
  VoidCallback? _step;

  @override
  void initState() {
    super.initState();
    _land = CountryPolygons.world(widget.outlines, widget.visitedCodes);
  }

  @override
  void didUpdateWidget(TripMapView old) {
    super.didUpdateWidget(old);
    if (old.outlines != widget.outlines ||
        old.visitedCodes != widget.visitedCodes) {
      _land = CountryPolygons.world(widget.outlines, widget.visitedCodes);
    }
    final top = MediaQuery.viewPaddingOf(context).top;
    if (old.selected?.id != widget.selected?.id) {
      final fit = _fit(top);
      if (fit != null) _flyTo(fit);
    } else if (widget.place case final place? when place != old.place) {
      final fit = _placeFit(place, top);
      if (fit != null) _flyTo(fit);
    }
  }

  /// Camera fit that shows [place] apart from the trip's other places, or
  /// `null` when it is already on screen and apart.
  CameraFit? _placeFit(JourneyStop place, double top) {
    final camera = _map.camera;
    final at = camera.latLngToScreenOffset(place.center.latLng);
    // A visit to the same spot again (there and back) is not "another
    // place": zooming can't move them apart.
    final others = [
      for (final p in widget.selected?.places ?? const <JourneyStop>[])
        if (p != place && p.center != place.center)
          (camera.latLngToScreenOffset(p.center.latLng) - at).distance,
    ];
    final nearest = others.isEmpty ? double.infinity : others.reduce(math.min);
    final open = Rect.fromLTRB(
      MapSizes.fitPaddingSide,
      top + MapSizes.focusFitTop,
      camera.size.width - MapSizes.fitPaddingSide,
      camera.size.height - widget.bottomInset,
    );
    if (open.contains(at) && nearest >= MapSizes.placeApart) return null;
    final zoom = nearest >= MapSizes.placeApart
        ? camera.zoom
        : camera.zoom + math.log(MapSizes.placeApart / nearest) / math.ln2;
    final z = math.min(zoom, MapSizes.maxZoom);
    return CameraFit.coordinates(
      coordinates: [place.center.latLng],
      maxZoom: z,
      minZoom: z,
      padding: EdgeInsets.fromLTRB(
        0,
        top + MapSizes.focusFitTop,
        0,
        widget.bottomInset + MapSizes.fitPaddingAboveSheet,
      ),
    );
  }

  /// The nearest stop dot within [MapSizes.tapSlop] of a tap picks it (in
  /// the trip in focus) or opens its trip; elsewhere clears the pick.
  void _onTap(TapPosition tap, LatLng _) {
    final at = tap.relative;
    if (at == null) return;
    final camera = _map.camera;
    final focus = widget.selected;
    ({Journey journey, JourneyStop stop, double d})? best;
    for (final journey in widget.journeys) {
      for (final stop in journey.stops) {
        final d =
            (camera.latLngToScreenOffset(stop.center.latLng) - at).distance;
        // The trip in focus wins ties, so its dots stay easy to hit.
        final bias = journey == focus ? MapSizes.tapSlop / 2 : 0;
        if (d - bias < MapSizes.tapSlop &&
            (best == null || d - bias < best.d)) {
          best = (journey: journey, stop: stop, d: d - bias);
        }
      }
    }
    if (best == null) {
      widget.onEmptyTap?.call();
      if (focus != null) widget.onPlace(null);
    } else if (focus != null && best.journey == focus) {
      if (focus.places.contains(best.stop)) widget.onPlace(best.stop);
    } else {
      widget.onSelect(best.journey.id);
    }
  }

  @override
  void dispose() {
    _flight.dispose();
    _map.dispose();
    super.dispose();
  }

  /// Animates the camera to [fit]; jumps when animations are turned off.
  void _flyTo(CameraFit fit) {
    _stopFlight();
    if (MediaQuery.disableAnimationsOf(context)) {
      _map.fitCamera(fit);
      return;
    }
    final from = _map.camera;
    final to = fit.fit(from);
    final eased = CurvedAnimation(parent: _flight, curve: Curves.easeInOut);
    final lat = Tween(begin: from.center.latitude, end: to.center.latitude);
    final lon = Tween(begin: from.center.longitude, end: to.center.longitude);
    final zoom = Tween(begin: from.zoom, end: to.zoom);
    final step = _step = () => _map.move(
      LatLng(lat.evaluate(eased), lon.evaluate(eased)),
      zoom.evaluate(eased),
    );
    _flight
      ..addListener(step)
      ..forward(from: 0);
  }

  /// Stops a flight, e.g. when the user grabs the map.
  void _stopFlight() {
    _flight.stop();
    if (_step case final step?) _flight.removeListener(step);
    _step = null;
  }

  /// Camera fit for the trip in focus, or for every trip.
  CameraFit? _fit(double top) {
    final focus = widget.selected;
    final points = [
      for (final j in focus == null ? widget.journeys : [focus])
        for (final s in j.stops) s.center.latLng,
    ];
    if (points.isEmpty) return null;
    final extra = focus == null ? 0.0 : MapSizes.focusFitExtra;
    return CameraFit.coordinates(
      coordinates: points,
      maxZoom: focus == null ? MapSizes.fitMaxZoom : MapSizes.focusFitMaxZoom,
      padding: EdgeInsets.fromLTRB(
        MapSizes.fitPaddingSide + extra,
        top + (focus == null ? MapSizes.fitPaddingTop : MapSizes.focusFitTop),
        MapSizes.fitPaddingSide + extra,
        widget.bottomInset + MapSizes.fitPaddingAboveSheet + extra,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.viewPaddingOf(context).top;
    final focus = widget.selected;
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: MapSizes.mapTextMaxScale,
      child: FlutterMap(
        mapController: _map,
        options: MapOptions(
          backgroundColor: AppColors.mapWater,
          minZoom: MapSizes.minZoom,
          maxZoom: MapSizes.maxZoom,
          initialZoom: MapSizes.minZoom,
          initialCameraFit: _fit(top),
          onPointerDown: (_, _) => _stopFlight(),
          onTap: _onTap,
          interactionOptions: const InteractionOptions(
            flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
          ),
        ),
        children: [
          PolygonLayer(polygons: _land),
          MapWaterLayers(details: widget.details),
          MapLabelsLayer(
            labels: widget.details.labels,
            visitedCodes: widget.visitedCodes,
            pins: [
              for (final j in focus == null ? widget.journeys : [focus])
                for (final stop in j.stops) stop.center,
              ?widget.home,
            ],
            pinRadius: focus == null ? MapSizes.pin / 2 : MapSizes.focusPin,
          ),
          TripRoutesLayer(
            journeys: widget.journeys,
            palette: widget.palette,
            selectedId: widget.selected?.id,
          ),
          if (widget.home case final home?) HomeMarkerLayer(home: home),
          TripPinsLayer(
            journeys: widget.journeys,
            selected: widget.selected,
            place: widget.place,
            palette: widget.palette,
            thumbnails: widget.thumbnails,
            placeNames: widget.placeNames,
            onVisible: widget.onPinsVisible,
            onSelect: widget.onSelect,
            onPlace: widget.onPlace,
          ),
        ],
      ),
    );
  }
}
