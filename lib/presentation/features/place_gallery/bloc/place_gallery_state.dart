import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travel_wrapped/presentation/common/app_notice.dart';

part 'place_gallery_state.freezed.dart';

/// State of a place's photo gallery.
@freezed
sealed class PlaceGalleryState with _$PlaceGalleryState {
  const factory PlaceGalleryState.showing({
    /// Gallery asset IDs of the place's photos, oldest first.
    required List<String> photoIds,

    /// The photo this place shows on the map.
    required String pinPhotoId,

    /// Whether [pinPhotoId] was chosen by the user (not picked
    /// automatically).
    @Default(false) bool pinChosen,

    /// Grid thumbnails loaded so far, by photo ID.
    @Default({}) Map<String, Uint8List> thumbnails,

    /// A one-off message, e.g. after the pin photo changed.
    AppNotice? notice,
  }) = PlaceGalleryShowing;
}
