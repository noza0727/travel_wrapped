import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_screen_photo.dart';
import 'package:travel_wrapped/domain/usecases/set_pin_photo.dart';
import 'package:travel_wrapped/presentation/common/app_notice.dart';
import 'package:travel_wrapped/presentation/features/photo_viewer/bloc/photo_viewer_state.dart';

/// Shows a list of gallery photos full screen, loading the one on screen
/// and its neighbours so a swipe never lands on a blank page. The photos
/// are one place's, so the one on screen can become its map pin photo.
class PhotoViewerCubit extends Cubit<PhotoViewerState> {
  PhotoViewerCubit(
    this._screenPhoto,
    this._setPin, {
    required List<String> photoIds,
    required int index,
    required String pinPhotoId,
  }) : super(
         PhotoViewerState.showing(
           photoIds: photoIds,
           index: index,
           pinPhotoId: pinPhotoId,
         ),
       );

  final GetScreenPhotoUseCase _screenPhoto;
  final SetPinPhotoUseCase _setPin;

  /// Photo IDs asked for already, so each loads once.
  final _requested = <String>{};

  /// Neighbours on each side loaded ahead of a swipe.
  static const _ahead = 1;

  /// Starts loading the first photo and its neighbours.
  Future<void> load() => show(state.index);

  /// Moves to the photo at [index] and loads it and its neighbours.
  Future<void> show(int index) async {
    emit(state.copyWith(index: index, notice: null));
    final ids = state.photoIds;
    final wanted = [
      for (var i = index - _ahead; i <= index + _ahead; i++)
        if (i >= 0 && i < ids.length && _requested.add(ids[i])) ids[i],
    ];
    await Future.wait(wanted.map(_load));
  }

  /// Shows the photo on screen on the place's map pin.
  Future<void> usePinPhoto() async {
    final id = state.photoIds[state.index];
    final result = await _setPin(SetPinPhotoParams(state.photoIds, id));
    if (isClosed) return;
    emit(
      result.fold(
        (_) => state.copyWith(notice: AppNotice.pinPhotoSaveFailed),
        (_) => state.copyWith(pinPhotoId: id, notice: AppNotice.pinPhotoSet),
      ),
    );
  }

  Future<void> _load(String id) async {
    final result = await _screenPhoto(PhotoIdParams(id));
    if (isClosed) return;
    emit(
      result.fold(
        (_) => state.copyWith(failed: {...state.failed, id}, notice: null),
        (bytes) =>
            state.copyWith(images: {...state.images, id: bytes}, notice: null),
      ),
    );
  }
}
