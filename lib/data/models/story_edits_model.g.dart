// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'story_edits_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StoryEditsModel _$StoryEditsModelFromJson(Map<String, dynamic> json) =>
    _StoryEditsModel(
      coverPhotoId: json['coverPhotoId'] as String?,
      photoIds: (json['photoIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$StoryEditsModelToJson(_StoryEditsModel instance) =>
    <String, dynamic>{
      'coverPhotoId': instance.coverPhotoId,
      'photoIds': instance.photoIds,
    };
