import 'dart:typed_data';

import 'package:flutter_map/flutter_map.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/presentation/common/country_polygons.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/journey_palette.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/trip_pins_layer.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/trip_routes_layer.dart';

/// The Map tab's map: bundled country shapes (no tiles), every trip's
/// route and one photo pin per trip, fitted above the trips sheet.
class TripMapView extends StatefulWidget {
  const TripMapView({
    super.key,
    required this.journeys,
    required this.outlines,
    required this.visitedCodes,
    required this.palette,
    required this.thumbnails,
    required this.placeNames,
    required this.bottomInset,
    required this.onPinsVisible,
  });

  /// Journeys newest first.
  final List<Journey> journeys;
  final List<CountryOutline> outlines;
  final Set<String> visitedCodes;
  final JourneyPalette palette;
  final Map<String, Uint8List> thumbnails;
  final Map<GeoPoint, String> placeNames;

  /// Height covered by the sheet at the bottom; trips are fitted above it.
  final double bottomInset;
  final ValueChanged<VisiblePins> onPinsVisible;

  @override
  State<TripMapView> createState() => _TripMapViewState();
}

class _TripMapViewState extends State<TripMapView> {
  late List<Polygon> _land;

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
  }

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.viewPaddingOf(context).top;
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: MapSizes.mapTextMaxScale,
      child: _buildMap(top),
    );
  }

  Widget _buildMap(double top) {
    final stops = [
      for (final j in widget.journeys)
        for (final s in j.stops) s.center.latLng,
    ];
    return FlutterMap(
      options: MapOptions(
        backgroundColor: AppColors.mapWater,
        minZoom: MapSizes.minZoom,
        maxZoom: MapSizes.maxZoom,
        initialZoom: MapSizes.minZoom,
        initialCameraFit: stops.isEmpty
            ? null
            : CameraFit.coordinates(
                coordinates: stops,
                maxZoom: MapSizes.fitMaxZoom,
                padding: EdgeInsets.fromLTRB(
                  MapSizes.fitPaddingSide,
                  top + MapSizes.fitPaddingTop,
                  MapSizes.fitPaddingSide,
                  widget.bottomInset + MapSizes.fitPaddingAboveSheet,
                ),
              ),
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
        ),
      ),
      children: [
        PolygonLayer(polygons: _land),
        TripRoutesLayer(journeys: widget.journeys, palette: widget.palette),
        TripPinsLayer(
          journeys: widget.journeys,
          palette: widget.palette,
          thumbnails: widget.thumbnails,
          placeNames: widget.placeNames,
          onVisible: widget.onPinsVisible,
        ),
      ],
    );
  }
}
