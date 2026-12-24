import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travel_wrapped/domain/entities/country_album.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/presentation/common/app_notice.dart';

part 'edit_story_state.freezed.dart';

/// State of the screen where the user changes a country's cover and story.
@freezed
sealed class EditStoryState with _$EditStoryState {
  const factory EditStoryState.initial() = EditStoryInitial;
  const factory EditStoryState.loading() = EditStoryLoading;
  const factory EditStoryState.loaded({
    required CountryAlbum album,

    /// Thumbnail bytes by gallery photo ID, loaded as tiles appear.
    required Map<String, Uint8List> thumbnails,

    /// Screen-sized bytes by gallery photo ID, for the full-screen preview.
    @Default(<String, Uint8List>{}) Map<String, Uint8List> screenPhotos,

    /// Photos whose screen-sized image could not be loaded.
    @Default(<String>{}) Set<String> failedScreenPhotos,

    /// One-off message for a snackbar, e.g. when saving failed.
    AppNotice? notice,
  }) = EditStoryLoaded;
  const factory EditStoryState.error(Failure failure) = EditStoryError;
}
