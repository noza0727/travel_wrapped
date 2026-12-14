import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';

/// One photo in a country's story.
class StoryMoment extends Equatable {
  /// Creates a story moment.
  const StoryMoment({
    required this.photoId,
    required this.takenAt,
    required this.location,
  });

  /// Gallery asset ID.
  final String photoId;
  final DateTime takenAt;

  /// Where the photo was taken, kept for naming the place later.
  final GeoPoint location;

  @override
  List<Object?> get props => [photoId, takenAt, location];
}

/// A short, date-ordered photo story of one visited country.
class CountryStory extends Equatable {
  /// Creates a story; [moments] are oldest first and never empty.
  const CountryStory({required this.country, required this.moments});

  final Country country;
  final List<StoryMoment> moments;

  @override
  List<Object?> get props => [country, moments];
}
