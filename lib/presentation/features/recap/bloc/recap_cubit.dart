import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/domain/usecases/get_country_outlines.dart';
import 'package:travel_wrapped/domain/usecases/get_map_details.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_screen_photo.dart';
import 'package:travel_wrapped/domain/usecases/get_travel_recap.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';
import 'package:travel_wrapped/presentation/features/recap/bloc/recap_country_spots.dart';
import 'package:travel_wrapped/presentation/features/recap/bloc/recap_state.dart';

/// Loads the recap, steps through its slides and loads their photos.
class RecapCubit extends Cubit<RecapState> {
  RecapCubit(
    this._recap,
    this._outlines,
    this._details,
    this._thumbnail,
    this._screenPhoto,
  ) : super(const RecapState.initial());

  final GetTravelRecapUseCase _recap;
  final GetCountryOutlinesUseCase _outlines;
  final GetMapDetailsUseCase _details;
  final GetPhotoThumbnailUseCase _thumbnail;
  final GetScreenPhotoUseCase _screenPhoto;

  /// Photos loaded but not shown yet: shown together once per turn of the
  /// event loop, not one rebuild each.
  final _arrived = <String, Uint8List>{};
  var _showScheduled = false;

  /// Builds the recap and loads the map borders and country name spots,
  /// then the photos.
  Future<void> load() async {
    emit(const RecapState.loading());
    final (recap, outlines, details) = await (
      _recap(const NoParams()),
      _outlines(const NoParams()),
      _details(const NoParams()),
    ).wait;
    if (isClosed) return;
    recap.fold((failure) => emit(RecapState.error(failure.message)), (recap) {
      // The map slides still work without land or names.
      final shapes = outlines.getOrElse((_) => const <CountryOutline>[]);
      final labels = details.getOrElse((_) => MapDetails.empty).labels;
      emit(
        RecapState.loaded(
          recap: recap,
          slide: recap.slides.first,
          outlines: shapes,
          countryLabels: RecapCountrySpots.of(recap, shapes, labels),
        ),
      );
      _loadPhotos(recap);
    });
  }

  /// Moves to the next slide; stays on the last one.
  void next() => _step(1);

  /// Moves to the previous slide; stays on the first one.
  void previous() => _step(-1);

  void _step(int by) {
    final current = state;
    if (current is! RecapLoaded) return;
    final slides = current.recap.slides;
    final index = (slides.indexOf(current.slide) + by).clamp(
      0,
      slides.length - 1,
    );
    if (slides[index] != current.slide) {
      emit(current.copyWith(slide: slides[index]));
    }
  }

  /// Loads every photo the slides show, in slide order. The favourite
  /// fills the screen, so it is loaded sharp.
  void _loadPhotos(TravelRecap recap) {
    final favorite = recap.favorite?.photoId;
    final thumbs = <String>{
      ...recap.highlightPhotoIds.take(2),
      for (final c in recap.featuredCities) c.photoId,
      ...recap.wallPhotoIds,
      ...?recap.busiestDay?.photoIds,
    }..remove(favorite);
    for (final id in thumbs) {
      _load(id, () => _thumbnail(PhotoIdParams(id)));
    }
    if (favorite != null) {
      _load(favorite, () => _screenPhoto(PhotoIdParams(favorite)));
    }
  }

  /// Loads one photo; a missing one (e.g. offline iCloud) stays blank.
  Future<void> _load(
    String id,
    Future<Either<Failure, Uint8List>> Function() request,
  ) async {
    final result = await request();
    if (isClosed) return;
    result.fold((_) {}, (bytes) {
      _arrived[id] = bytes;
      if (_showScheduled) return;
      _showScheduled = true;
      Future(_showArrived);
    });
  }

  void _showArrived() {
    _showScheduled = false;
    final current = state;
    if (_arrived.isEmpty || isClosed || current is! RecapLoaded) return;
    emit(current.copyWith(photos: {...current.photos, ..._arrived}));
    _arrived.clear();
  }
}
