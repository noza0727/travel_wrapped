import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/entities/pin_photo_choices.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';
import 'package:travel_wrapped/domain/usecases/build_journeys.dart';
import 'package:travel_wrapped/domain/usecases/get_country_outlines.dart';
import 'package:travel_wrapped/domain/usecases/get_latest_scan.dart';
import 'package:travel_wrapped/domain/usecases/get_map_details.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_pin_photos.dart';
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
    this._details,
    this._thumbnail,
    this._placeNames,
    this._pinPhotos,
    this._scan,
  ) : super(const TripMapState.initial());

  final BuildJourneysUseCase _journeys;
  final GetTripsUseCase _trips;
  final GetCountryOutlinesUseCase _outlines;
  final GetMapDetailsUseCase _details;
  final GetPhotoThumbnailUseCase _thumbnail;
  final GetPlaceNamesUseCase _placeNames;
  final GetPinPhotosUseCase _pinPhotos;
  final GetLatestScanUseCase _scan;

  /// Journeys as built, before the user's pin photo choices are applied.
  var _built = const <Journey>[];

  /// Photo IDs and places asked for already, so each is loaded once.
  final _requested = <String>{};
  final _requestedPlaces = <GeoPoint>{};

  /// Photos that failed to load (e.g. offline), and when; asked again
  /// after [_retryAfter].
  final _failed = <String, DateTime>{};
  static const _retryAfter = Duration(seconds: 15);

  /// Thumbnails loaded but not shown yet: they are shown together once
  /// per turn of the event loop, not one rebuild each.
  final _arrived = <String, Uint8List>{};
  var _showScheduled = false;

  /// Loads journeys, kept countries, borders and map details.
  Future<void> load() async {
    emit(const TripMapState.loading());
    final (journeys, trips, outlines, details, pins, scan) = await (
      _journeys(const NoParams()),
      _trips(const NoParams()),
      _outlines(const NoParams()),
      _details(const NoParams()),
      _pinPhotos(const NoParams()),
      _scan(const NoParams()),
    ).wait;
    if (isClosed) return;
    final failure = [
      journeys.getLeft().toNullable(),
      trips.getLeft().toNullable(),
    ].nonNulls.firstOrNull;
    if (failure != null) return emit(TripMapState.error(failure.message));
    _built = journeys.getOrElse((_) => const []);
    emit(
      TripMapState.loaded(
        // Without saved choices every pin shows its automatic photo.
        journeys: pins.getOrElse((_) => PinPhotoChoices.none).applyTo(_built),
        // The map still works without land, so borders never fail the tab.
        outlines: outlines.getOrElse((_) => const <CountryOutline>[]),
        // Names, rivers and lakes are extras: without them the map is plainer.
        details: details.getOrElse((_) => MapDetails.empty),
        home: scan.toNullable()?.home?.center,
        visitedCodes: {
          for (final v in trips.getOrElse((_) => const [])) v.country.code,
        },
      ),
    );
  }

  /// Reads the pin photo choices again (e.g. after the gallery changed
  /// one) and shows them, keeping the trip and place in focus.
  Future<void> refreshPinPhotos() async {
    final result = await _pinPhotos(const NoParams());
    final current = state;
    if (isClosed || current is! TripMapLoaded) return;
    final choices = result.getOrElse((_) => PinPhotoChoices.none);
    final next = current.copyWith(journeys: choices.applyTo(_built));
    emit(next);
    final places = next.selected?.places ?? const [];
    loadThumbnails([for (final p in places) p.pinPhotoId]);
  }

  /// Orders the trip list by [sort].
  void sortBy(JourneySort sort) {
    final current = state;
    if (current is TripMapLoaded) emit(current.copyWith(sort: sort));
  }

  /// Puts the journey with [id] in focus, or shows all trips for `null`,
  /// and starts loading the photos and names its places list needs.
  void select(String? id) {
    final current = state;
    if (current is! TripMapLoaded || current.selectedId == id) return;
    final next = current.copyWith(selectedId: id, placeIndex: null);
    emit(next);
    final places = next.selected?.places ?? const [];
    if (places.isEmpty) return;
    loadThumbnails([for (final p in places) p.pinPhotoId]);
    loadPlaceNames([for (final p in places) p.center]);
  }

  /// Highlights the place at [index] of the trip in focus, or none.
  void selectPlace(int? index) {
    final current = state;
    if (current is TripMapLoaded && current.selectedId != null) {
      emit(current.copyWith(placeIndex: index));
    }
  }

  /// Loads small thumbnails for pins on screen that don't have one yet.
  /// Each shows as soon as it is ready, so one slow photo (e.g. still in
  /// iCloud) never holds back the rest.
  Future<void> loadThumbnails(Iterable<String> photoIds) async {
    final now = DateTime.now();
    final ids = [
      for (final id in photoIds)
        if (_mayAsk(id, now) && _requested.add(id)) id,
    ];
    if (ids.isEmpty) return;
    await Future.wait(ids.map(_loadThumbnail));
    _showArrived();
  }

  /// Whether [id] may be asked for: never asked, or failed long enough ago.
  bool _mayAsk(String id, DateTime now) {
    final failedAt = _failed[id];
    if (failedAt == null) return true;
    if (now.difference(failedAt) < _retryAfter) return false;
    _failed.remove(id);
    _requested.remove(id);
    return true;
  }

  Future<void> _loadThumbnail(String id) async {
    final result = await _thumbnail(PhotoIdParams(id, small: true));
    if (isClosed) return;
    result.fold((_) => _failed[id] = DateTime.now(), (bytes) {
      _arrived[id] = bytes;
      if (_showScheduled) return;
      _showScheduled = true;
      Future(_showArrived);
    });
  }

  void _showArrived() {
    _showScheduled = false;
    final current = state;
    if (_arrived.isEmpty || isClosed || current is! TripMapLoaded) return;
    emit(current.copyWith(thumbnails: {...current.thumbnails, ..._arrived}));
    _arrived.clear();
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
