import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travel_wrapped/domain/entities/story_moment.dart';
import 'package:travel_wrapped/core/errors/failures.dart';

part 'country_story_state.freezed.dart';

/// State of the full-screen country story.
@freezed
sealed class CountryStoryState with _$CountryStoryState {
  const factory CountryStoryState.initial() = CountryStoryInitial;
  const factory CountryStoryState.loading() = CountryStoryLoading;
  const factory CountryStoryState.playing({
    required CountryStory story,

    /// Index into the story's moments of the photo on screen.
    required int index,

    /// Small, quick-to-load photo bytes by gallery photo ID, shown until
    /// the sharp one arrives.
    required Map<String, Uint8List> previews,

    /// Screen-sized photo bytes by gallery photo ID. Photos kept only in
    /// iCloud are downloaded first, so these can take a while.
    required Map<String, Uint8List> images,

    /// Photos whose screen-sized image could not be loaded.
    required Set<String> failed,
  }) = CountryStoryPlaying;

  /// The last photo ran out: the story should close.
  const factory CountryStoryState.finished() = CountryStoryFinished;
  const factory CountryStoryState.error(Failure failure) = CountryStoryError;
}

/// What to show for the current photo of a playing story.
extension CountryStoryPlayingView on CountryStoryPlaying {
  String get _currentId => story.moments[index].photoId;

  /// The sharp image if it's here, else the preview, else `null`.
  Uint8List? get currentImage => images[_currentId] ?? previews[_currentId];

  /// Whether the current photo is done loading, so its timer may run.
  bool get currentReady =>
      images.containsKey(_currentId) || failed.contains(_currentId);
}
