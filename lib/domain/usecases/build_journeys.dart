import 'dart:math' as math;

import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/config/trip_rules.dart';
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
  /// near [home] or at a lived-in place end a journey, and short outings
  /// near home are not journeys at all. Stops in countries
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
                TripRules.current.homeRadiusKm) ||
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
      for (final group in groups.reversed) ?_journey(group, home, preferences),
    ];
  }

  static bool _breaksJourney(LocatedPhoto previous, LocatedPhoto next) {
    final gapDays =
        TripAnalysis.dayOf(next.takenAt) - TripAnalysis.dayOf(previous.takenAt);
    final rules = TripRules.current;
    if (gapDays >= rules.sameAreaGapDays) return true;
    return gapDays >= rules.newTripGapDays &&
        TripAnalysis.distanceKm(previous.location, next.location) >
            rules.sameAreaKm;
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
        if (d.length >= TripRules.current.livedInMinDays &&
            d.reduce(math.max) - d.reduce(math.min) >=
                TripRules.current.livedInMinSpanDays)
          cell,
    };
  }

  static Journey? _journey(
    List<LocatedPhoto> photos,
    HomeArea? homeArea,
    TripPreferences preferences,
  ) {
    if (homeArea != null && _isOuting(photos, homeArea)) return null;
    final home = homeArea?.center;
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

  /// Whether [photos] (oldest first) are a short outing near [home]
  /// rather than a trip; see [TripRules.outingMaxKm]. Crossing a border
  /// always makes a trip, however close.
  static bool _isOuting(List<LocatedPhoto> photos, HomeArea home) {
    final rules = TripRules.current;
    final days =
        TripAnalysis.dayOf(photos.last.takenAt) -
        TripAnalysis.dayOf(photos.first.takenAt) +
        1;
    return days <= rules.outingMaxDays &&
        photos.every(
          (p) =>
              p.country.code == home.country.code &&
              TripAnalysis.distanceKm(home.center, p.location) <=
                  rules.outingMaxKm,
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
      kind: km > TripRules.current.flightMinKm ? LegKind.flight : LegKind.road,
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
