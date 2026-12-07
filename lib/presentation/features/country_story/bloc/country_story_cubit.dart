import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_wrapped/domain/entities/story_moment.dart';
import 'package:travel_wrapped/domain/usecases/get_country_album.dart';
import 'package:travel_wrapped/domain/usecases/get_country_story.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_screen_photo.dart';
import 'package:travel_wrapped/presentation/features/country_story/bloc/country_story_state.dart';

/// Plays one country's photo story: which photo is showing, and its image.
///
/// Small previews load all at once so something shows straight away;
/// sharp images load one at a time, the photo on screen first.
class CountryStoryCubit extends Cubit<CountryStoryState> {
  CountryStoryCubit(this._getStory, this._screenPhoto, this._preview)
    : super(const CountryStoryState.initial());

  final GetCountryStoryUseCase _getStory;
  final GetScreenPhotoUseCase _screenPhoto;
  final GetPhotoThumbnailUseCase _preview;

  bool _loadingImages = false;

  /// Loads the story for the country with ISO [code] and starts it.
  Future<void> load(String code) async {
    emit(const CountryStoryState.loading());
    final result = await _getStory(CountryCodeParams(code));
    if (isClosed) return;
    await result.fold(
      (failure) async => emit(CountryStoryState.error(failure.message)),
      (story) async {
        emit(
          CountryStoryState.playing(
            story: story,
            index: 0,
            previews: const {},
            images: const {},
            failed: const {},
          ),
        );
        await Future.wait([_loadPreviews(story), _loadImages()]);
      },
    );
  }

  /// Shows the next photo, or finishes after the last one.
  void next() {
    final s = state;
    if (s is! CountryStoryPlaying) return;
    if (s.index < s.story.moments.length - 1) {
      emit(s.copyWith(index: s.index + 1));
    } else {
      emit(const CountryStoryState.finished());
    }
  }

  /// Shows the previous photo; stays on the first one.
  void previous() {
    final s = state;
    if (s is CountryStoryPlaying && s.index > 0) {
      emit(s.copyWith(index: s.index - 1));
    }
  }

  Future<void> _loadPreviews(CountryStory story) => Future.wait([
    for (final moment in story.moments)
      _preview(PhotoIdParams(moment.photoId)).then((result) {
        final s = state;
        if (isClosed || s is! CountryStoryPlaying) return;
        if (result.toNullable() case final Uint8List bytes) {
          emit(s.copyWith(previews: {...s.previews, moment.photoId: bytes}));
        }
      }),
  ]);

  /// Downloads sharp images one by one,
  /// always the nearest one from the photo on screen onwards,
  /// so skipping ahead re-prioritises.
  Future<void> _loadImages() async {
    if (_loadingImages) return;
    _loadingImages = true;
    try {
      while (true) {
        final s = state;
        if (isClosed || s is! CountryStoryPlaying) return;
        final id = _nextToLoad(s);
        if (id == null) return;
        final result = await _screenPhoto(PhotoIdParams(id));
        final latest = state;
        if (isClosed || latest is! CountryStoryPlaying) return;
        emit(
          result.fold(
            (_) => latest.copyWith(failed: {...latest.failed, id}),
            (bytes) => latest.copyWith(images: {...latest.images, id: bytes}),
          ),
        );
      }
    } finally {
      _loadingImages = false;
    }
  }

  static String? _nextToLoad(CountryStoryPlaying s) {
    final moments = s.story.moments;
    for (var k = 0; k < moments.length; k++) {
      final id = moments[(s.index + k) % moments.length].photoId;
      if (!s.images.containsKey(id) && !s.failed.contains(id)) return id;
    }
    return null;
  }
}
