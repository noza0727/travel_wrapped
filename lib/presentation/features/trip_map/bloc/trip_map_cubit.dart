import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/usecases/build_journeys.dart';
import 'package:travel_wrapped/domain/usecases/get_country_outlines.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_place_names.dart';
import 'package:travel_wrapped/domain/usecases/get_trips.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';
import 'package:travel_wrapped/presentation/features/trip_map/bloc/trip_map_state.dart';

/// Loads the user's journeys, the base map and pin photos for the Map tab.
class TripMapCubit extends Cubit<TripMapState> {
  TripMapCubit(
    this._journeys,
    this._trips,
    this._outlines,
    this._thumbnail,
    this._placeNames,
  ) : super(const TripMapState.initial());

  final BuildJourneysUseCase _journeys;
  final GetTripsUseCase _trips;
  final GetCountryOutlinesUseCase _outlines;
  final GetPhotoThumbnailUseCase _thumbnail;
  final GetPlaceNamesUseCase _placeNames;

  /// Photo IDs and places asked for already, so each is loaded once.
  final _requested = <String>{};
  final _requestedPlaces = <GeoPoint>{};

  /// Loads journeys, kept countries and borders.
  Future<void> load() async {
    emit(const TripMapState.loading());
    final (journeys, trips, outlines) = await (
      _journeys(const NoParams()),
      _trips(const NoParams()),
      _outlines(const NoParams()),
    ).wait;
    if (isClosed) return;
    final failure = [
      journeys.getLeft().toNullable(),
      trips.getLeft().toNullable(),
    ].nonNulls.firstOrNull;
    if (failure != null) return emit(TripMapState.error(failure.message));
    emit(
      TripMapState.loaded(
        journeys: journeys.getOrElse((_) => const []),
        // The map still works without land, so borders never fail the tab.
        outlines: outlines.getOrElse((_) => const <CountryOutline>[]),
        visitedCodes: {
          for (final v in trips.getOrElse((_) => const [])) v.country.code,
        },
      ),
    );
  }

  /// Orders the trip list by [sort].
  void sortBy(JourneySort sort) {
    final current = state;
    if (current is TripMapLoaded) emit(current.copyWith(sort: sort));
  }

  /// Loads small thumbnails for pins on screen that don't have one yet.
  Future<void> loadThumbnails(Iterable<String> photoIds) async {
    final ids = [
      for (final id in photoIds)
        if (_requested.add(id)) id,
    ];
    if (ids.isEmpty) return;
    final results = await Future.wait(
      ids.map((id) => _thumbnail(PhotoIdParams(id, small: true))),
    );
    if (isClosed) return;
    final loaded = <String, Uint8List>{
      for (var i = 0; i < ids.length; i++)
        if (results[i].toNullable() case final Uint8List bytes) ids[i]: bytes,
    };
    final current = state;
    if (loaded.isNotEmpty && current is TripMapLoaded) {
      emit(current.copyWith(thumbnails: {...current.thumbnails, ...loaded}));
    }
  }

  /// Looks up names for pins on screen that don't have one yet. Until a
  /// name arrives (or when offline) pins show the country.
  Future<void> loadPlaceNames(Iterable<GeoPoint> places) async {
    final points = [
      for (final p in places)
        if (_requestedPlaces.add(p)) p,
    ];
    if (points.isEmpty) return;
    final result = await _placeNames(PlacePointsParams(points));
    if (isClosed) return;
    final names = result.getOrElse((_) => const {});
    // Unnamed places can be asked again, e.g. once back online.
    _requestedPlaces.removeAll(points.where((p) => !names.containsKey(p)));
    final current = state;
    if (names.isNotEmpty && current is TripMapLoaded) {
      emit(current.copyWith(placeNames: {...current.placeNames, ...names}));
    }
  }
}
