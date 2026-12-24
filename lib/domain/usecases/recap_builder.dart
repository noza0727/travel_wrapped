import 'package:travel_wrapped/core/config/trip_rules.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/entities/journey_leg.dart';
import 'package:travel_wrapped/domain/entities/journey_stop.dart';
import 'package:travel_wrapped/domain/entities/located_photo.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/domain/usecases/trip_analysis.dart';

/// Adds trips up into a [TravelRecap]. Pure: no I/O.
class RecapBuilder {
  RecapBuilder._();

  /// Most cities shown off on the cities slide.
  static const maxFeatured = 6;

  /// Most decoration photos, photo-wall photos and busiest-day photos.
  static const maxHighlights = 6;
  static const maxWall = 24;
  static const maxDayPhotos = 3;

  /// Builds the recap of [journeys]. [photos] are the library's located
  /// photos (any order; only those on trips are used), [names] city names
  /// by stop center. Places with the same name count as one city.
  static TravelRecap build(
    List<Journey> journeys,
    List<LocatedPhoto> photos,
    Map<GeoPoint, String> names,
  ) {
    if (journeys.isEmpty) return TravelRecap.empty;
    final cities = _cities(journeys, names);
    final favorite = cities.reduce(
      (best, c) =>
          c.dayCount > best.dayCount ||
              (c.dayCount == best.dayCount && c.photoCount > best.photoCount)
          ? c
          : best,
    );
    final others = [...cities]
      ..remove(favorite)
      ..sort((a, b) => b.photoCount.compareTo(a.photoCount));
    final onTrips = {
      for (final j in journeys)
        for (final s in j.stops) ...s.photoIds,
    };
    final tripPhotos = [
      for (final p in photos)
        if (onTrips.contains(p.id)) p,
    ]..sort((a, b) => a.takenAt.compareTo(b.takenAt));
    // The way there from home is travel, so it counts; home itself is
    // never a place, city or country. The way back is not known.
    final legs = [for (final j in journeys) ...j.legs];
    final oldestFirst = journeys.reversed;

    return TravelRecap(
      dayCount: journeys.fold(0, (n, j) => n + j.dayCount),
      tripCount: journeys.length,
      photoCount: journeys.fold(
        0,
        (n, j) => n + j.stops.fold(0, (m, s) => m + s.photoCount),
      ),
      distanceKm: _km(legs),
      flightCount: legs.where((l) => l.kind == LegKind.flight).length,
      roadCount: legs.where((l) => l.kind == LegKind.road).length,
      countries: {for (final j in oldestFirst) ...j.countries}.toList(),
      cities: cities,
      featuredCities: _featured(cities),
      favorite: favorite,
      biggestTrip: _biggestTrip(journeys, names),
      busiestDay: _busiestDay(journeys, tripPhotos, names),
      hourCounts: tripPhotos.isEmpty ? const [] : _hourCounts(tripPhotos),
      highlightPhotoIds: [
        for (final c in others.isEmpty ? [favorite] : others) c.photoId,
      ].take(maxHighlights).toList(),
      wallPhotoIds: _spread(tripPhotos, maxWall).map((p) => p.id).toList(),
      firstYear: oldestFirst.first.startedAt.year,
    );
  }

  /// Cities in the order first visited. Same-named places in one country
  /// are one city (two Valencias in two countries stay apart). A place
  /// without a name yet (offline) joins a city within
  /// [TripRules.newPlaceKm] in its country, so it is not a new city.
  static List<RecapCity> _cities(
    List<Journey> journeys,
    Map<GeoPoint, String> names,
  ) {
    final stops = [for (final j in journeys) ...j.places]
      ..sort((a, b) => a.firstTakenAt.compareTo(b.firstTakenAt));
    final groups = <List<JourneyStop>>[];
    final named = <String, List<JourneyStop>>{};
    for (final stop in stops) {
      final name = names[stop.center];
      if (name == null) continue;
      final key = '${stop.country.code}|$name';
      final group = named[key];
      if (group != null) {
        group.add(stop);
      } else {
        groups.add(named[key] = [stop]);
      }
    }
    for (final stop in stops) {
      if (names[stop.center] != null) continue;
      final near = groups.where(
        (g) =>
            g.first.country.code == stop.country.code &&
            TripAnalysis.distanceKm(g.first.center, stop.center) <=
                TripRules.current.newPlaceKm,
      );
      if (near.firstOrNull case final group?) {
        group.add(stop);
      } else {
        groups.add([stop]);
      }
    }
    for (final group in groups) {
      group.sort((a, b) => a.firstTakenAt.compareTo(b.firstTakenAt));
    }
    groups.sort((a, b) => a.first.firstTakenAt.compareTo(b.first.firstTakenAt));
    return [
      for (final visits in groups)
        if (visits.reduce((a, b) => b.photoCount > a.photoCount ? b : a)
            case final top)
          RecapCity(
            name:
                visits.map((v) => names[v.center]).nonNulls.firstOrNull ??
                visits.first.country.name,
            country: visits.first.country,
            dayCount: visits.fold(0, (n, s) => n + s.dayCount),
            photoCount: visits.fold(0, (n, s) => n + s.photoCount),
            photoId: top.pinPhotoId,
            location: top.center,
          ),
    ];
  }

  /// Best city of each country in turn (countries with the longest stays
  /// first), then each one's second best, and so on.
  static List<RecapCity> _featured(List<RecapCity> cities) {
    final byCountry = <Country, List<RecapCity>>{};
    for (final c in cities) {
      byCountry.putIfAbsent(c.country, () => []).add(c);
    }
    final queues = [
      for (final list in byCountry.values)
        [...list]..sort((a, b) => b.dayCount.compareTo(a.dayCount)),
    ]..sort((a, b) => b.first.dayCount.compareTo(a.first.dayCount));
    final featured = <RecapCity>[];
    for (var round = 0; featured.length < maxFeatured; round++) {
      final picks = [
        for (final q in queues)
          if (round < q.length) q[round],
      ];
      if (picks.isEmpty) break;
      featured.addAll(picks.take(maxFeatured - featured.length));
    }
    return featured;
  }

  /// The trip with the most days (then the longest), without the leg
  /// that leaves home.
  static RecapTrip _biggestTrip(
    List<Journey> journeys,
    Map<GeoPoint, String> names,
  ) {
    final j = journeys.reduce(
      (a, b) =>
          b.dayCount > a.dayCount ||
              (b.dayCount == a.dayCount &&
                  _km(_tripLegs(b)) > _km(_tripLegs(a)))
          ? b
          : a,
    );
    final placeNames = <String>[];
    for (final s in j.places) {
      final name = names[s.center] ?? s.country.name;
      if (placeNames.lastOrNull != name) placeNames.add(name);
    }
    final legs = _tripLegs(j);
    return RecapTrip(
      journey: Journey(
        id: j.id,
        startedAt: j.startedAt,
        endedAt: j.endedAt,
        stops: j.stops,
        legs: legs,
        distanceKm: _km(legs),
        countries: j.countries,
        title: j.title,
      ),
      placeNames: placeNames,
    );
  }

  /// [journey]'s legs without the one from home, as the biggest trip is
  /// drawn.
  static List<JourneyLeg> _tripLegs(Journey journey) => [
    for (final l in journey.legs)
      if (!l.isDeparture) l,
  ];

  static double _km(List<JourneyLeg> legs) =>
      legs.fold(0, (n, l) => n + l.distanceKm);

  static RecapDay? _busiestDay(
    List<Journey> journeys,
    List<LocatedPhoto> tripPhotos,
    Map<GeoPoint, String> names,
  ) {
    if (tripPhotos.isEmpty) return null;
    final byDay = <DateTime, List<LocatedPhoto>>{};
    for (final p in tripPhotos) {
      final t = _sunTime(p);
      byDay.putIfAbsent(DateTime(t.year, t.month, t.day), () => []).add(p);
    }
    final best = byDay.entries.reduce(
      (a, b) => b.value.length > a.value.length ? b : a,
    );
    final ids = {for (final p in best.value) p.id};
    final stop = [for (final j in journeys) ...j.stops].reduce(
      (a, b) =>
          b.photoIds.where(ids.contains).length >
              a.photoIds.where(ids.contains).length
          ? b
          : a,
    );
    return RecapDay(
      date: best.key,
      photoCount: best.value.length,
      place: names[stop.center] ?? stop.country.name,
      country: stop.country,
      photoIds: _spread(best.value, maxDayPhotos).map((p) => p.id).toList(),
    );
  }

  /// Photos per hour of the day where each was taken. Photo times follow
  /// the phone's clock, so the hour is shifted by longitude (sun time).
  static List<int> _hourCounts(List<LocatedPhoto> photos) {
    final counts = List.filled(24, 0);
    for (final p in photos) {
      counts[_sunTime(p).hour]++;
    }
    return counts;
  }

  /// When [photo] was taken by the sun where it was taken (UTC plus one
  /// hour per 15° east), so a day in Tokyo stays one day for someone who
  /// lives in New York. Read its date and hour; its zone is UTC.
  static DateTime _sunTime(LocatedPhoto photo) => photo.takenAt.toUtc().add(
    Duration(minutes: (photo.location.longitude / 15 * 60).round()),
  );

  /// Up to [max] items picked evenly from [items].
  static List<T> _spread<T>(List<T> items, int max) {
    if (items.length <= max) return items;
    return [for (var i = 0; i < max; i++) items[i * items.length ~/ max]];
  }
}
