import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_wrapped/domain/entities/story_edits.dart';
import 'package:travel_wrapped/domain/usecases/get_country_album.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_screen_photo.dart';
import 'package:travel_wrapped/domain/usecases/save_story_edits.dart';
import 'package:travel_wrapped/presentation/common/app_notice.dart';
import 'package:travel_wrapped/presentation/features/edit_story/bloc/edit_story_state.dart';

/// Changes one country's cover and story photos, saving every change.
class EditStoryCubit extends Cubit<EditStoryState> {
  EditStoryCubit(
    this._getAlbum,
    this._saveEdits,
    this._thumbnail,
    this._screenPhoto,
  ) : super(const EditStoryState.initial());

  final GetCountryAlbumUseCase _getAlbum;
  final SaveStoryEditsUseCase _saveEdits;
  final GetPhotoThumbnailUseCase _thumbnail;
  final GetScreenPhotoUseCase _screenPhoto;

  late String _code;
  final _requested = <String>{};
  final _requestedScreen = <String>{};

  /// Loads the album of the country with ISO [code].
  Future<void> load(String code) async {
    _code = code;
    emit(const EditStoryState.loading());
    final result = await _getAlbum(CountryCodeParams(code));
    if (isClosed) return;
    result.fold(
      (failure) => emit(EditStoryState.error(failure)),
      (album) =>
          emit(EditStoryState.loaded(album: album, thumbnails: const {})),
    );
  }

  /// Loads the thumbnail of [photoId] once, when a tile first needs it.
  Future<void> loadThumbnail(String photoId) async {
    if (!_requested.add(photoId)) return;
    final result = await _thumbnail(PhotoIdParams(photoId));
    if (isClosed) return;
    final s = state;
    if (s is! EditStoryLoaded) return;
    if (result.toNullable() case final Uint8List bytes) {
      emit(
        s.copyWith(thumbnails: {...s.thumbnails, photoId: bytes}, notice: null),
      );
    }
  }

  /// Loads the screen-sized image of [photoId] once, for the preview.
  /// Photos kept only in iCloud are downloaded first.
  Future<void> loadScreenPhoto(String photoId) async {
    if (!_requestedScreen.add(photoId)) return;
    final result = await _screenPhoto(PhotoIdParams(photoId));
    if (isClosed) return;
    final s = state;
    if (s is! EditStoryLoaded) return;
    emit(
      result.fold(
        (_) => s.copyWith(
          failedScreenPhotos: {...s.failedScreenPhotos, photoId},
          notice: null,
        ),
        (bytes) => s.copyWith(
          screenPhotos: {...s.screenPhotos, photoId: bytes},
          notice: null,
        ),
      ),
    );
  }

  /// Makes [photoId] the country's cover.
  Future<void> setCover(String photoId) =>
      _change((edits, _) => edits.withCover(photoId));

  /// Takes [photoId] out of the story; the last photo always stays.
  Future<void> removePhoto(String photoId) => _change(
    (edits, ids) =>
        ids.length > 1 ? edits.withPhotos([...ids]..remove(photoId)) : null,
  );

  /// Puts [newId] in the story where [oldId] was.
  Future<void> replacePhoto(String oldId, String newId) => _change(
    (edits, ids) =>
        edits.withPhotos([for (final id in ids) id == oldId ? newId : id]),
  );

  /// Adds [photoId] to the story, up to the longest story allowed.
  Future<void> addPhoto(String photoId) => _change(
    (edits, ids) => ids.length < GetCountryAlbumUseCase.maxMoments
        ? edits.withPhotos([...ids, photoId])
        : null,
  );

  /// Forgets every change: cover and story are picked automatically again.
  Future<void> reset() => _change((_, _) => const StoryEdits());

  /// Applies [edit] to the current edits and story photo IDs, saves the
  /// result and reloads the album. A `null` result means "no change".
  Future<void> _change(
    StoryEdits? Function(StoryEdits edits, List<String> storyIds) edit,
  ) async {
    final s = state;
    if (s is! EditStoryLoaded) return;
    final ids = [for (final m in s.album.story) m.photoId];
    final next = edit(s.album.edits, ids);
    if (next == null || next == s.album.edits) return;
    final saved = await _saveEdits(SaveStoryEditsParams(_code, next));
    if (isClosed) return;
    if (saved.isLeft()) {
      emit(s.copyWith(notice: AppNotice.saveFailed));
      return;
    }
    final album = await _getAlbum(CountryCodeParams(_code));
    if (isClosed) return;
    final latest = state;
    if (latest is! EditStoryLoaded) return;
    album.fold(
      (failure) => emit(latest.copyWith(notice: AppNotice.tripsNotLoaded)),
      (a) => emit(latest.copyWith(album: a, notice: null)),
    );
  }
}
