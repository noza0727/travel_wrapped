part of 'build_journeys.dart';

/// Turns one journey's photos (oldest first) into stops: one point per day
/// (two on a travel day), then consecutive points close together join.
List<JourneyStop> _stops(List<LocatedPhoto> photos) {
  final tallies = <_StopTally>[];
  for (final point in _dayPoints(photos)) {
    final last = tallies.lastOrNull;
    if (last != null &&
        TripAnalysis.distanceKm(last.center, point.center) <=
            TripRules.current.newPlaceKm) {
      last.add(point);
    } else {
      tallies.add(_StopTally(point));
    }
  }
  return [for (final t in tallies) t.build()];
}

List<_DayPoint> _dayPoints(List<LocatedPhoto> photos) {
  final points = <_DayPoint>[];
  var start = 0;
  for (var i = 1; i <= photos.length; i++) {
    if (i == photos.length ||
        TripAnalysis.dayOf(photos[i].takenAt) !=
            TripAnalysis.dayOf(photos[start].takenAt)) {
      points.addAll(_splitDay(photos.sublist(start, i)));
      start = i;
    }
  }
  return points;
}

/// Splits a day by time into two parts more than
/// [TripRules.daySplitKm] apart. Of all such splits, it takes
/// the one with the longest pause between photos: the flight or the drive.
List<_DayPoint> _splitDay(List<LocatedPhoto> day) {
  Duration? longestPause;
  var splitAt = 0;
  for (var k = 1; k < day.length; k++) {
    final km = TripAnalysis.distanceKm(
      _median(day.sublist(0, k)),
      _median(day.sublist(k)),
    );
    if (km <= TripRules.current.daySplitKm) continue;
    final pause = day[k].takenAt.difference(day[k - 1].takenAt);
    if (longestPause == null || pause > longestPause) {
      longestPause = pause;
      splitAt = k;
    }
  }
  if (splitAt == 0) return [_DayPoint(day)];
  return [_DayPoint(day.sublist(0, splitAt)), _DayPoint(day.sublist(splitAt))];
}

GeoPoint _median(List<LocatedPhoto> photos) {
  double middle(List<double> values) {
    values.sort();
    final mid = values.length ~/ 2;
    return values.length.isOdd
        ? values[mid]
        : (values[mid - 1] + values[mid]) / 2;
  }

  return GeoPoint(
    middle([for (final p in photos) p.location.latitude]),
    middle([for (final p in photos) p.location.longitude]),
  );
}

class _DayPoint {
  _DayPoint(this.photos) : center = _median(photos);

  final List<LocatedPhoto> photos;
  final GeoPoint center;
}

class _StopTally {
  _StopTally(_DayPoint first) {
    add(first);
  }

  final _points = <_DayPoint>[];

  GeoPoint get center {
    var lat = 0.0, lon = 0.0;
    for (final p in _points) {
      lat += p.center.latitude;
      lon += p.center.longitude;
    }
    return GeoPoint(lat / _points.length, lon / _points.length);
  }

  void add(_DayPoint point) => _points.add(point);

  JourneyStop build() {
    final photos = [for (final p in _points) ...p.photos];
    final byDay = <int, List<LocatedPhoto>>{};
    final byCountry = <Country, int>{};
    for (final p in photos) {
      byDay.putIfAbsent(TripAnalysis.dayOf(p.takenAt), () => []).add(p);
      byCountry.update(p.country, (n) => n + 1, ifAbsent: () => 1);
    }
    final busiest = byDay.values.reduce((a, b) => b.length > a.length ? b : a);
    final country = byCountry.entries
        .reduce((a, b) => b.value > a.value ? b : a)
        .key;
    return JourneyStop(
      center: center,
      country: country,
      firstTakenAt: photos.first.takenAt,
      lastTakenAt: photos.last.takenAt,
      dayCount: byDay.length,
      photoCount: photos.length,
      coverPhotoId: busiest.first.id,
      photoIds: [for (final p in photos) p.id],
    );
  }
}
