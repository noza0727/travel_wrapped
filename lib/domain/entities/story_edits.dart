import 'package:equatable/equatable.dart';

/// The user's changes to one country's cover and story photos.
class StoryEdits extends Equatable {
  /// Creates edits; `null` fields mean "pick automatically".
  const StoryEdits({this.coverPhotoId, this.photoIds});

  /// Gallery asset ID of the chosen cover photo.
  final String? coverPhotoId;

  /// Gallery asset IDs of the chosen story photos.
  final List<String>? photoIds;

  /// Whether nothing was changed.
  bool get isEmpty => coverPhotoId == null && photoIds == null;

  /// Returns a copy with [id] as the cover.
  StoryEdits withCover(String id) =>
      StoryEdits(coverPhotoId: id, photoIds: photoIds);

  /// Returns a copy with [ids] as the story photos.
  StoryEdits withPhotos(List<String> ids) =>
      StoryEdits(coverPhotoId: coverPhotoId, photoIds: ids);

  @override
  List<Object?> get props => [coverPhotoId, photoIds];
}
