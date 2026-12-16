import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';

/// One place a journey stayed at, built from whole days of photos.
class JourneyStop extends Equatable {
  /// Creates a stop.
  const JourneyStop({
    required this.center,
    required this.country,
    required this.firstTakenAt,
    required this.lastTakenAt,
    required this.dayCount,
    required this.photoCount,
    required this.coverPhotoId,
  });

  /// Mean of the stop's day points.
  final GeoPoint center;

  /// Country most of the stop's photos were taken in.
  final Country country;
  final DateTime firstTakenAt;
  final DateTime lastTakenAt;

  /// Distinct calendar days with at least one photo at this stop.
  final int dayCount;
  final int photoCount;

  /// Gallery asset ID: the first photo of the busiest day at this stop.
  final String coverPhotoId;

  /// Whether this looks like an airport stop; same rule as [CountryVisit].
  bool get looksLikeLayover =>
      dayCount <= CountryVisit.layoverMaxDays &&
      photoCount <= CountryVisit.layoverMaxPhotos;

  @override
  List<Object?> get props => [
    center,
    country,
    firstTakenAt,
    lastTakenAt,
    dayCount,
    photoCount,
    coverPhotoId,
  ];
}
