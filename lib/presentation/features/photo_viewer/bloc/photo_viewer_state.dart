import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travel_wrapped/presentation/common/app_notice.dart';

part 'photo_viewer_state.freezed.dart';

/// State of the full-screen photo viewer.
@freezed
sealed class PhotoViewerState with _$PhotoViewerState {
  const factory PhotoViewerState.showing({
    /// Gallery asset IDs to swipe through, oldest first.
    required List<String> photoIds,

    /// The photo on screen.
    required int index,

    /// The photo the place shows on the map.
    required String pinPhotoId,

    /// A one-off message, e.g. after the pin photo changed.
    AppNotice? notice,

    /// Screen-sized images loaded so far, by photo ID.
    @Default({}) Map<String, Uint8List> images,

    /// Photos that couldn't be loaded (e.g. deleted from the gallery).
    @Default({}) Set<String> failed,
  }) = PhotoViewerShowing;
}
