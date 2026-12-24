import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/entities/journey_stop.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';

part 'trip_map_state.freezed.dart';

/// Order of the trip list on the Map tab.
enum JourneySort { newest, oldest, longest, mostPlaces }

/// State of the Map tab.
@freezed
sealed class TripMapState with _$TripMapState {
  const factory TripMapState.initial() = TripMapInitial;
  const factory TripMapState.loading() = TripMapLoading;
  const factory TripMapState.loaded({
    /// Every journey, newest first.
    required List<Journey> journeys,

    /// Country borders for the base map.
    required List<CountryOutline> outlines,

    /// Countries the user kept (home excluded), filled on the map.
    required Set<String> visitedCodes,

    /// Names, rivers and lakes drawn on the base map.
    @Default(MapDetails.empty) MapDetails details,
    @Default(JourneySort.newest) JourneySort sort,

    /// The journey in focus; `null` shows all trips.
    String? selectedId,

    /// The place picked in the trip in focus, as an index into its
    /// [Journey.places]; its pin and row are highlighted.
    int? placeIndex,

    /// Small pin thumbnails by gallery photo ID, loaded as pins show.
    @Default({}) Map<String, Uint8List> thumbnails,

    /// Place names by stop center, looked up as pins show.
    @Default({}) Map<GeoPoint, String> placeNames,

    /// Home, marked with a 🏠 on the map; `null` without a home. On this
    /// device only: never shared.
    GeoPoint? home,
  }) = TripMapLoaded;
  const factory TripMapState.error(String message) = TripMapError;
}

/// Derived values for the Map tab.
extension TripMapLoadedX on TripMapLoaded {
  /// Distinct places across all trips.
  int get placeCount => journeys.fold(0, (n, j) => n + j.placeCount);

  /// Total length of all trips.
  double get totalKm => journeys.fold(0, (n, j) => n + j.distanceKm);

  /// The journey in focus, if any.
  Journey? get selected =>
      journeys.where((j) => j.id == selectedId).firstOrNull;

  /// The picked place of the journey in focus, if any.
  JourneyStop? get place {
    final places = selected?.places, i = placeIndex;
    return places == null || i == null || i >= places.length ? null : places[i];
  }

  /// [journeys] in the chosen [sort] order.
  List<Journey> get sorted => switch (sort) {
    JourneySort.newest => journeys,
    JourneySort.oldest => journeys.reversed.toList(),
    JourneySort.longest => [
      ...journeys,
    ]..sort((a, b) => b.distanceKm.compareTo(a.distanceKm)),
    JourneySort.mostPlaces => [
      ...journeys,
    ]..sort((a, b) => b.placeCount.compareTo(a.placeCount)),
  };
}
