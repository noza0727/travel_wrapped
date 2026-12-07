import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/story_edits.dart';
import 'package:travel_wrapped/domain/entities/story_moment.dart';

/// All of one country's trip photos, with its cover and story picked out.
class CountryAlbum extends Equatable {
  /// Creates an album.
  const CountryAlbum({
    required this.country,
    required this.photos,
    required this.coverPhotoId,
    required this.story,
    required this.edits,
  });

  final Country country;

  /// Every photo taken in the country away from home, oldest first.
  final List<StoryMoment> photos;

  /// Gallery asset ID of the cover photo.
  final String coverPhotoId;

  /// The story's photos, oldest first and never empty.
  final List<StoryMoment> story;

  /// What the user changed; empty when everything is automatic.
  final StoryEdits edits;

  @override
  List<Object?> get props => [country, photos, coverPhotoId, story, edits];
}
