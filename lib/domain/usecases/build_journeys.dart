import 'dart:math' as math;

import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/home_area.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/entities/journey_leg.dart';
import 'package:travel_wrapped/domain/entities/journey_stop.dart';
import 'package:travel_wrapped/domain/entities/located_photo.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/domain/repositories/preferences_repository.dart';
import 'package:travel_wrapped/domain/repositories/scan_repository.dart';
import 'package:travel_wrapped/domain/usecases/trip_analysis.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

part 'build_journeys_stops.dart';

/// Splits the photo library into journeys (trips away from home), newest
/// first, each a route of stops joined by legs. The pure work is [build].
class BuildJourneysUseCase implements UseCase<List<Journey>, NoParams> {
  /// Creates the use case.
  const BuildJourneysUseCase(this._scans, this._preferences);

  /// Away photos this many days apart (and far apart) start a new journey.
  static const newTripGapDays = 10;

  /// Photos closer than this stay in one journey across a [newTripGapDays]
  /// gap, e.g. a quiet week during a long stay.
  static const sameAreaKm = 100.0;

  /// Away photos this many days apart always start a new journey.
  static const sameAreaGapDays = 30;

  /// A grid cell with photos on this many different days…
  static const livedInMinDays = 30;

  /// …spread over at least this many days is a place the user lived.
  /// Its photos end journeys like home photos and are never stops.
  static const livedInMinSpanDays = 180;

  /// A day whose photos form two groups this far apart is split in two.
  static const travelSplitKm = 50.0;

  /// A day point this close to the current stop's center joins that stop.
  static const stopJoinKm = 15.0;

  /// Legs longer than this are flights; shorter ones are road.
  static const flightMinKm = 700.0;

  final ScanRepository _scans;
  final PreferencesRepository _preferences;

  @override
  Future<Either<Failure, List<Journey>>> call(NoParams params) async {
    final scan = await _scans.latest();
    final preferences = await _preferences.tripPreferences();
    return scan.flatMap(
      (s) => preferences.map((p) => build(s.photos, s.home, p)),
    );
  }

  /// Builds the journeys from [photos] (any order), newest first. Photos
  /// near [home] or at a lived-in place end a journey. Stops in countries
  /// the user hid in [preferences] are dropped, and so are journeys left
  /// without stops.
  static List<Journey> build(
    List<LocatedPhoto> photos,
    HomeArea? home,
    TripPreferences preferences,
  ) {
    final sorted = [...photos]..sort((a, b) => a.takenAt.compareTo(b.takenAt));
    final livedIn = _livedInCells(sorted);
    bool settled(LocatedPhoto p) =>
        (home != null &&
            TripAnalysis.distanceKm(home.center, p.location) <=
                HomeArea.radiusKm) ||
        livedIn.contains(TripAnalysis.cellKey(p.location));

    final groups = <List<LocatedPhoto>>[];
    List<LocatedPhoto>? current;
    for (final photo in sorted) {
      if (settled(photo)) {
        current = null;
      } else if (current == null || _breaksJourney(current.last, photo)) {
        groups.add(current = [photo]);
      } else {
        current.add(photo);
      }
    }
    return [
      for (final group in groups.reversed)
        ?_journey(group, home?.center, preferences),
    ];
  }

  static bool _breaksJourney(LocatedPhoto previous, LocatedPhoto next) {
    final gapDays =
        TripAnalysis.dayOf(next.takenAt) - TripAnalysis.dayOf(previous.takenAt);
    if (gapDays >= sameAreaGapDays) return true;
    return gapDays >= newTripGapDays &&
        TripAnalysis.distanceKm(previous.location, next.location) > sameAreaKm;
  }

  static Set<int> _livedInCells(List<LocatedPhoto> photos) {
    final days = <int, Set<int>>{};
    for (final p in photos) {
      days
          .putIfAbsent(TripAnalysis.cellKey(p.location), () => {})
          .add(TripAnalysis.dayOf(p.takenAt));
    }
    return {
      for (final MapEntry(key: cell, value: d) in days.entries)
        if (d.length >= livedInMinDays &&
            d.reduce(math.max) - d.reduce(math.min) >= livedInMinSpanDays)
          cell,
    };
  }

  static Journey? _journey(
    List<LocatedPhoto> photos,
    GeoPoint? home,
    TripPreferences preferences,
  ) {
    final stops = [
      for (final stop in _stops(photos))
        if (preferences.countryChoices[stop.country.code] != false) stop,
    ];
    if (stops.isEmpty) return null;
    final legs = [
      if (home != null) _leg(home, stops.first.center, isDeparture: true),
      for (var i = 1; i < stops.length; i++)
        _leg(stops[i - 1].center, stops[i].center, isDeparture: false),
    ];
    final countries = _countries(stops);
    return Journey(
      id: photos.first.id,
      startedAt: stops.first.firstTakenAt,
      endedAt: stops.last.lastTakenAt,
      stops: stops,
      legs: legs,
      distanceKm: legs.fold(0, (sum, leg) => sum + leg.distanceKm),
      countries: countries,
      title: Journey.titleFor(countries),
    );
  }

  static JourneyLeg _leg(
    GeoPoint from,
    GeoPoint to, {
    required bool isDeparture,
  }) {
    final km = TripAnalysis.distanceKm(from, to);
    return JourneyLeg(
      from: from,
      to: to,
      distanceKm: km,
      kind: km > flightMinKm ? LegKind.flight : LegKind.road,
      isDeparture: isDeparture,
    );
  }

  /// Countries of the real stops; only layovers falls back to all stops,
  /// so a journey always has a title.
  static List<Country> _countries(List<JourneyStop> stops) {
    final real = [
      for (final s in stops)
        if (!s.looksLikeLayover) s,
    ];
    return {for (final s in real.isEmpty ? stops : real) s.country}.toList();
  }
}
