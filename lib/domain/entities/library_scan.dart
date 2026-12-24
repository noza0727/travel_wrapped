import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/domain/entities/home_area.dart';
import 'package:travel_wrapped/domain/entities/located_photo.dart';

/// Progress, and eventually the result, of scanning the photo library.
class LibraryScan extends Equatable {
  /// Creates a scan snapshot.
  const LibraryScan({
    required this.scanned,
    required this.total,
    required this.photos,
    required this.home,
    required this.visits,
    required this.photosWithoutLocation,
    required this.isComplete,
  });

  /// Photos read so far.
  final int scanned;

  /// Photos in the library.
  final int total;

  /// Every photo that has a country, newest first.
  final List<LocatedPhoto> photos;

  /// Detected home, or `null` if the photos don't show one yet.
  final HomeArea? home;

  /// Countries visited away from [home], in the order they were found.
  final List<CountryVisit> visits;

  /// Photos with no GPS data (or GPS outside any country).
  final int photosWithoutLocation;

  /// Whether every photo has been read.
  final bool isComplete;

  /// Returns a copy with a new [home] and [visits], e.g. after the user
  /// confirmed or rejected home.
  LibraryScan withSummary({
    required HomeArea? home,
    required List<CountryVisit> visits,
  }) => LibraryScan(
    scanned: scanned,
    total: total,
    photos: photos,
    home: home,
    visits: visits,
    photosWithoutLocation: photosWithoutLocation,
    isComplete: isComplete,
  );

  @override
  List<Object?> get props => [
    scanned,
    total,
    photos,
    home,
    visits,
    photosWithoutLocation,
    isComplete,
  ];
}
