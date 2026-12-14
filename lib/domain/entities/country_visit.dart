import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/domain/entities/country.dart';

/// Everything the scan learned about one visited country (away from home).
class CountryVisit extends Equatable {
  /// Creates a visit summary.
  const CountryVisit({
    required this.country,
    required this.photoCount,
    required this.dayCount,
    required this.firstTakenAt,
    required this.lastTakenAt,
    required this.coverPhotoId,
  });

  /// A stop this short is probably a layover, not a trip.
  static const layoverMaxDays = 1;
  static const layoverMaxPhotos = 5;

  final Country country;
  final int photoCount;

  /// Distinct calendar days with at least one photo.
  final int dayCount;
  final DateTime firstTakenAt;
  final DateTime lastTakenAt;

  /// Gallery asset ID of a photo that represents this country.
  final String coverPhotoId;

  /// Whether this looks like an airport stop rather than a real visit.
  bool get looksLikeLayover =>
      dayCount <= layoverMaxDays && photoCount <= layoverMaxPhotos;

  /// Returns a copy with [id] as the cover photo.
  CountryVisit withCover(String id) => CountryVisit(
    country: country,
    photoCount: photoCount,
    dayCount: dayCount,
    firstTakenAt: firstTakenAt,
    lastTakenAt: lastTakenAt,
    coverPhotoId: id,
  );

  /// Sort order for trip lists: most days first, then most photos.
  static int byLongestStay(CountryVisit a, CountryVisit b) {
    final byDays = b.dayCount.compareTo(a.dayCount);
    return byDays != 0 ? byDays : b.photoCount.compareTo(a.photoCount);
  }

  @override
  List<Object?> get props => [
    country,
    photoCount,
    dayCount,
    firstTakenAt,
    lastTakenAt,
    coverPhotoId,
  ];
}
