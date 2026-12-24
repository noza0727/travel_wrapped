import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_wrapped/domain/entities/pin_photo_choices.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_pin_photos.dart';
import 'package:travel_wrapped/domain/usecases/set_pin_photo.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';
import 'package:travel_wrapped/presentation/common/app_notice.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/bloc/place_gallery_state.dart';

/// Holds a place's photos for its gallery grid, loads each grid thumbnail
/// once, and lets the user pick which photo shows on the map pin.
class PlaceGalleryCubit extends Cubit<PlaceGalleryState> {
  PlaceGalleryCubit(
    this._thumbnail,
    this._getPins,
    this._setPin,
    List<String> photoIds,
    this._automaticId,
  ) : super(
        PlaceGalleryState.showing(photoIds: photoIds, pinPhotoId: _automaticId),
      );

  final GetPhotoThumbnailUseCase _thumbnail;
  final GetPinPhotosUseCase _getPins;
  final SetPinPhotoUseCase _setPin;

  /// The photo picked for the pin when the user hasn't chosen one.
  final String _automaticId;

  /// Photo IDs asked for already, so each loads once.
  final _requested = <String>{};

  /// Reads which photo this place shows on the map, e.g. on open and
  /// after the full-screen viewer changed it.
  Future<void> loadPin() async {
    final result = await _getPins(const NoParams());
    if (isClosed) return;
    _showPin(result.getOrElse((_) => PinPhotoChoices.none), notice: null);
  }

  /// Shows [photoId] on this place's map pin.
  Future<void> usePinPhoto(String photoId) =>
      _save(photoId, AppNotice.pinPhotoSet);

  /// Goes back to the automatically picked pin photo.
  Future<void> useAutomatic() => _save(null, AppNotice.pinPhotoAutomatic);

  Future<void> _save(String? photoId, AppNotice done) async {
    final result = await _setPin(SetPinPhotoParams(state.photoIds, photoId));
    if (isClosed) return;
    result.fold(
      (_) => emit(state.copyWith(notice: AppNotice.pinPhotoSaveFailed)),
      (choices) => _showPin(choices, notice: done),
    );
  }

  void _showPin(PinPhotoChoices choices, {required AppNotice? notice}) {
    final chosen = choices.forPlace(state.photoIds);
    final pinId = chosen ?? _automaticId;
    // The header photo may be far down the grid, so load it now.
    loadThumbnail(pinId);
    emit(
      state.copyWith(
        pinPhotoId: pinId,
        pinChosen: chosen != null,
        notice: notice,
      ),
    );
  }

  /// Loads the thumbnail of [photoId] unless it was asked for already.
  Future<void> loadThumbnail(String photoId) async {
    if (!_requested.add(photoId)) return;
    final result = await _thumbnail(PhotoIdParams(photoId));
    if (isClosed) return;
    if (result.toNullable() case final Uint8List bytes) {
      emit(
        state.copyWith(
          thumbnails: {...state.thumbnails, photoId: bytes},
          notice: null,
        ),
      );
    }
  }
}
