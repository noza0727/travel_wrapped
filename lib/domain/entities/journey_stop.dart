import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/core/config/trip_rules.dart';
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
    required this.photoIds,
    this.chosenPhotoId,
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

  /// Gallery asset ID picked automatically: the first photo of the busiest
  /// day at this stop.
  final String coverPhotoId;

  /// Gallery asset ID of the photo the user chose to show on the map for
  /// this stop, if any. One of [photoIds].
  final String? chosenPhotoId;

  /// The photo shown for this stop on the map and in lists: the user's
  /// choice, else the automatic [coverPhotoId].
  String get pinPhotoId => chosenPhotoId ?? coverPhotoId;

  /// Gallery asset IDs of every photo at this stop, oldest first. IDs
  /// only, never the images.
  final List<String> photoIds;

  /// A copy showing [id] on the map (`null`: back to the automatic photo).
  JourneyStop withChosenPhoto(String? id) => JourneyStop(
    center: center,
    country: country,
    firstTakenAt: firstTakenAt,
    lastTakenAt: lastTakenAt,
    dayCount: dayCount,
    photoCount: photoCount,
    coverPhotoId: coverPhotoId,
    photoIds: photoIds,
    chosenPhotoId: id,
  );

  /// Whether this looks like an airport stop; same rule as [CountryVisit].
  bool get looksLikeLayover =>
      dayCount <= TripRules.current.layoverMaxDays &&
      photoCount <= TripRules.current.layoverMaxPhotos;

  @override
  List<Object?> get props => [
    center,
    country,
    firstTakenAt,
    lastTakenAt,
    dayCount,
    photoCount,
    coverPhotoId,
    photoIds,
    chosenPhotoId,
  ];
}
