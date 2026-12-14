import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travel_wrapped/domain/entities/story_edits.dart';

part 'story_edits_model.freezed.dart';
part 'story_edits_model.g.dart';

/// Stored form of [StoryEdits].
@freezed
abstract class StoryEditsModel with _$StoryEditsModel {
  const factory StoryEditsModel({
    String? coverPhotoId,
    List<String>? photoIds,
  }) = _StoryEditsModel;

  factory StoryEditsModel.fromJson(Map<String, dynamic> json) =>
      _$StoryEditsModelFromJson(json);

  /// Builds the stored form of [entity].
  factory StoryEditsModel.fromEntity(StoryEdits entity) => StoryEditsModel(
    coverPhotoId: entity.coverPhotoId,
    photoIds: entity.photoIds,
  );
}

/// Converts a [StoryEditsModel] into domain [StoryEdits].
extension StoryEditsModelMapper on StoryEditsModel {
  StoryEdits toEntity() =>
      StoryEdits(coverPhotoId: coverPhotoId, photoIds: photoIds);
}
