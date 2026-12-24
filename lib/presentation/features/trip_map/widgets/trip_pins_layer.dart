import 'dart:typed_data';

import 'package:flutter_map/flutter_map.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/l10n/app_localizations.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/entities/journey_leg.dart';
import 'package:travel_wrapped/domain/entities/journey_stop.dart';
import 'package:travel_wrapped/presentation/common/place_label.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/journey_palette.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/map_pins.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/pin_label.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/pin_labels.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/route_curve.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/trip_pin.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/trip_routes_layer.dart';

/// Photos and places of the pins on screen.
typedef VisiblePins = ({Set<String> photoIds, Set<GeoPoint> places});

/// A [FlutterMap] child with photo pins and their name pills.
///
/// With no trip in focus: a pin per place, close ones (and whole trips
/// when zoomed out) folded together; tapping one (or its name) opens its
/// trip. With one in focus: a pin at each of its places, close
/// ones merged, and tapping one picks that place; the other trips keep a
/// faded pin each (no name) that switches to them.
class TripPinsLayer extends StatelessWidget {
  const TripPinsLayer({
    super.key,
    required this.journeys,
    required this.selected,
    required this.place,
    required this.palette,
    required this.thumbnails,
    required this.placeNames,
    required this.onVisible,
    required this.onSelect,
    required this.onPlace,
  });

  /// Journeys newest first.
  final List<Journey> journeys;

  /// The journey in focus, and its picked place, if any.
  final Journey? selected;
  final JourneyStop? place;
  final JourneyPalette palette;
  final Map<String, Uint8List> thumbnails;
  final Map<GeoPoint, String> placeNames;

  /// Called after a frame with what the pins on screen still need.
  final ValueChanged<VisiblePins> onVisible;

  /// Called with a journey's ID when its pin is tapped.
  final ValueChanged<String> onSelect;

  /// Called with a place of the trip in focus when its pin is tapped.
  final ValueChanged<JourneyStop?> onPlace;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final camera = MapCamera.of(context);
    final focus = selected;
    final size = focus == null ? MapSizes.pin : MapSizes.focusPin;
    final pins = focus == null
        ? overviewPins(camera, journeys, palette)
        : stopPins(camera, focus, palette);
    // The picked place names itself first and sits on top.
    final picked = pins.where((p) => p.members.contains(place)).firstOrNull;
    if (picked != null) pins.insert(0, pins.removeAt(pins.indexOf(picked)));
    final labels = placePinLabels(
      [
        for (final p in pins)
          (at: p.at, name: PlaceLabel.of(p.stop, placeNames, l10n)),
      ],
      screen: camera.size,
      style: Theme.of(context).textTheme.labelSmall,
      scaler: MediaQuery.textScalerOf(context),
      pinSize: size,
      legs: _legs(camera, focus),
    );
    final others = focus == null
        ? const <MapPin>[]
        : _otherTrips(camera, focus, pins);
    _reportVisible(camera, [...pins, ...others], size);
    return SizedBox.expand(
      child: Stack(
        children: [
          for (final pin in others.reversed) _buildFaded(l10n, pin),
          for (final (i, pin) in pins.indexed.toList().reversed)
            ..._buildPin(
              l10n,
              pin,
              labels[i],
              size,
              highlighted: pin == picked,
            ),
        ],
      ),
    );
  }

  List<Widget> _buildPin(
    AppLocalizations l10n,
    MapPin pin,
    PlacedLabel? label,
    double size, {
    required bool highlighted,
  }) {
    final name = PlaceLabel.of(pin.stop, placeNames, l10n);
    void tap() =>
        selected == null ? onSelect(pin.journey.id) : onPlace(pin.stop);
    return [
      if (label != null)
        Positioned.fromRect(
          rect: label.rect,
          child: PinLabel(
            name: name,
            side: label.side,
            highlighted: highlighted,
            onTap: tap,
          ),
        ),
      Positioned(
        left: pin.at.dx - size / 2,
        top: pin.at.dy - size / 2,
        child: TripPin(
          name: name,
          ring: pin.ring,
          photo: thumbnails[pin.stop.pinPhotoId],
          stacked: pin.stackedId == null
              ? null
              : (bytes: thumbnails[pin.stackedId]),
          size: size,
          onTap: tap,
        ),
      ),
    ];
  }

  /// Screen lines of the routes whose names are placed: the trip in
  /// focus, or every trip; drawn the same way as [TripRoutesLayer].
  List<List<Offset>> _legs(MapCamera camera, Journey? focus) {
    final lanes = <(int, int, int, int), int>{};
    return [
      for (final journey in focus == null ? journeys.reversed : [focus])
        for (final curve in RouteCurve.legs(
          TripRoutesLayer.project(camera, journey, palette, focus?.id).points,
          [for (final leg in journey.legs) leg.kind == LegKind.flight],
          lanes: lanes,
        ))
          curve.polyline,
    ];
  }

  /// One pin per other journey, left out where it would sit on a place
  /// of the trip in focus.
  List<MapPin> _otherTrips(
    MapCamera camera,
    Journey focus,
    List<MapPin> places,
  ) => [
    for (final pin in tripPins(camera, [
      for (final j in journeys)
        if (j != focus) j,
    ], palette))
      if (!places.any(
        (p) => (p.at - pin.at).distance < MapSizes.pinStackDistance,
      ))
        pin,
  ];

  Widget _buildFaded(AppLocalizations l10n, MapPin pin) => Positioned(
    left: pin.at.dx - MapSizes.pin / 2,
    top: pin.at.dy - MapSizes.pin / 2,
    child: Opacity(
      opacity: MapSizes.fadedPinOpacity,
      child: TripPin(
        name: PlaceLabel.of(pin.stop, placeNames, l10n),
        ring: pin.ring,
        photo: thumbnails[pin.stop.pinPhotoId],
        stacked: pin.stackedId == null
            ? null
            : (bytes: thumbnails[pin.stackedId]),
        onTap: () => onSelect(pin.journey.id),
      ),
    ),
  );

  void _reportVisible(MapCamera camera, List<MapPin> pins, double size) {
    final screen = (Offset.zero & camera.size).inflate(size);
    final onScreen = [
      for (final pin in pins)
        if (screen.contains(pin.at)) pin,
    ];
    if (onScreen.isEmpty) return;
    final visible = (
      photoIds: {
        for (final pin in onScreen) ...[pin.stop.pinPhotoId, ?pin.stackedId],
      },
      places: {for (final pin in onScreen) pin.stop.center},
    );
    WidgetsBinding.instance.addPostFrameCallback((_) => onVisible(visible));
  }
}
