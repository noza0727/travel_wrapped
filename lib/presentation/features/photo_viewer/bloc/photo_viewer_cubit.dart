import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_screen_photo.dart';
import 'package:travel_wrapped/domain/usecases/set_pin_photo.dart';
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

  /// How often the photo on screen is asked for again while it is stuck in
  /// iCloud, so it appears by itself once the phone is back online.
  static const retryEvery = Duration(seconds: 10);
  Timer? _retryTimer;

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

  /// Tries the photo on screen again, showing it as loading meanwhile.
  Future<void> retry() async {
    final id = state.photoIds[state.index];
    if (!state.inCloud.contains(id)) return;
    emit(state.copyWith(inCloud: {...state.inCloud}..remove(id), notice: null));
    await _load(id);
  }

  /// Shows the photo on screen on the place's map pin.
  Future<void> usePinPhoto() async {
    final id = state.photoIds[state.index];
    final result = await _setPin(SetPinPhotoParams(state.photoIds, id));
    if (isClosed) return;
    emit(
      result.fold(
        (_) => state.copyWith(notice: AppStrings.pinPhotoSaveFailed),
        (_) => state.copyWith(pinPhotoId: id, notice: AppStrings.pinPhotoSet),
      ),
    );
  }

  Future<void> _load(String id) async {
    final result = await _screenPhoto(PhotoIdParams(id));
    if (isClosed) return;
    emit(
      result.fold(
        (failure) => failure is PhotoInCloudFailure
            ? state.copyWith(inCloud: {...state.inCloud, id}, notice: null)
            : state.copyWith(
                failed: {...state.failed, id},
                inCloud: {...state.inCloud}..remove(id),
                notice: null,
              ),
        (bytes) => state.copyWith(
          images: {...state.images, id: bytes},
          inCloud: {...state.inCloud}..remove(id),
          notice: null,
        ),
      ),
    );
    if (state.inCloud.isNotEmpty) _scheduleRetry();
  }

  /// Quietly asks again for the photo on screen, for as long as any photo
  /// is stuck in iCloud. The offline message stays until the photo loads.
  void _scheduleRetry() {
    if (_retryTimer?.isActive ?? false) return;
    _retryTimer = Timer(retryEvery, () async {
      final id = state.photoIds[state.index];
      if (state.inCloud.contains(id)) await _load(id);
      if (!isClosed && state.inCloud.isNotEmpty) _scheduleRetry();
    });
  }

  @override
  Future<void> close() {
    _retryTimer?.cancel();
    return super.close();
  }
}
