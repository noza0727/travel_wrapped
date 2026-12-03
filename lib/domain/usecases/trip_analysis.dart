import 'dart:math' as math;

import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/home_area.dart';
import 'package:travel_wrapped/domain/entities/located_photo.dart';

/// Finds the user's home and groups the other photos into country visits.
///
/// Home is the ~10 km grid cell with photos on the most distinct days,
/// as long as those days span at least [minHomeSpanDays] — so a long
/// holiday is never mistaken for home. Photos are added incrementally.
class TripAnalysis {
  /// Grid resolution for home detection: 0.1° ≈ 11 km.
  static const cellsPerDegree = 10;

  /// A home needs photos on at least this many different days…
  static const minHomeDays = 10;

  /// …spread over at least this many days from first to last.
  static const minHomeSpanDays = 60;

  final _photos = <LocatedPhoto>[];
  final _cells = <int, _Cell>{};

  /// Every photo added so far, in the order added.
  List<LocatedPhoto> get photos => List.unmodifiable(_photos);

  /// Adds one located photo.
  void add(LocatedPhoto photo) {
    _photos.add(photo);
    _cells.putIfAbsent(_cellKey(photo.location), _Cell.new).add(photo);
  }

  /// Detects home and groups the remaining photos by country.
  ({HomeArea? home, List<CountryVisit> visits}) summarize() {
    final homeCell = _bestHomeCell();
    final center = homeCell?.center;
    final visits = <String, _VisitTally>{};
    var homeCount = 0;
    String? homeCover;
    for (final p in _photos) {
      if (center != null &&
          distanceKm(center, p.location) <= HomeArea.radiusKm) {
        homeCount++;
        homeCover ??= p.id;
        continue;
      }
      visits.putIfAbsent(p.country.code, () => _VisitTally(p)).add(p);
    }
    final home = homeCell == null
        ? null
        : HomeArea(
            center: center!,
            country: homeCell.country,
            photoCount: homeCount,
            coverPhotoId: homeCover!,
          );
    return (home: home, visits: [for (final v in visits.values) v.build()]);
  }

  _Cell? _bestHomeCell() {
    _Cell? best;
    for (final cell in _cells.values) {
      if (!cell.couldBeHome) continue;
      if (best == null || cell.days.length > best.days.length) best = cell;
    }
    return best;
  }

  static int _cellKey(GeoPoint p) {
    final row = ((p.latitude + 90) * cellsPerDegree).floor();
    final col = ((p.longitude + 180) * cellsPerDegree).floor();
    return row * 360 * cellsPerDegree + col;
  }

  /// Great-circle distance between two points, in kilometres.
  static double distanceKm(GeoPoint a, GeoPoint b) {
    const earthRadiusKm = 6371.0;
    double rad(double deg) => deg * math.pi / 180;
    final dLat = rad(b.latitude - a.latitude);
    final dLon = rad(b.longitude - a.longitude);
    final h =
        math.pow(math.sin(dLat / 2), 2) +
        math.cos(rad(a.latitude)) *
            math.cos(rad(b.latitude)) *
            math.pow(math.sin(dLon / 2), 2);
    return 2 * earthRadiusKm * math.asin(math.sqrt(h));
  }
}

/// Day number since the epoch, ignoring the time of day.
int _dayOf(DateTime t) =>
    DateTime.utc(t.year, t.month, t.day).millisecondsSinceEpoch ~/
    Duration.millisecondsPerDay;

class _Cell {
  final days = <int>{};
  late Country country;
  var _latSum = 0.0, _lonSum = 0.0, _count = 0;

  void add(LocatedPhoto p) {
    if (_count == 0) country = p.country;
    days.add(_dayOf(p.takenAt));
    _latSum += p.location.latitude;
    _lonSum += p.location.longitude;
    _count++;
  }

  GeoPoint get center => GeoPoint(_latSum / _count, _lonSum / _count);

  bool get couldBeHome =>
      days.length >= TripAnalysis.minHomeDays &&
      days.reduce(math.max) - days.reduce(math.min) >=
          TripAnalysis.minHomeSpanDays;
}

class _VisitTally {
  _VisitTally(LocatedPhoto first)
    : country = first.country,
      cover = first.id,
      firstAt = first.takenAt,
      lastAt = first.takenAt;

  final Country country;
  final String cover;
  final days = <int>{};
  DateTime firstAt, lastAt;
  var count = 0;

  void add(LocatedPhoto p) {
    count++;
    days.add(_dayOf(p.takenAt));
    if (p.takenAt.isBefore(firstAt)) firstAt = p.takenAt;
    if (p.takenAt.isAfter(lastAt)) lastAt = p.takenAt;
  }

  CountryVisit build() => CountryVisit(
    country: country,
    photoCount: count,
    dayCount: days.length,
    firstTakenAt: firstAt,
    lastTakenAt: lastAt,
    coverPhotoId: cover,
  );
}
