import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_trips.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';
import 'package:travel_wrapped/presentation/features/home/bloc/home_state.dart';

/// Loads the trips the user kept and their cover photos for Home.
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getTrips, this._thumbnail) : super(const HomeState.initial());

  final GetTripsUseCase _getTrips;
  final GetPhotoThumbnailUseCase _thumbnail;

  /// Loads trips, shows them, then fills in cover photos.
  Future<void> load() async {
    emit(const HomeState.loading());
    final result = await _getTrips(const NoParams());
    if (isClosed) return;
    await result.fold(
      (failure) async => emit(HomeState.error(failure.message)),
      (trips) async {
        emit(HomeState.loaded(trips: trips, covers: const {}));
        await _loadCovers(trips);
      },
    );
  }

  Future<void> _loadCovers(List<CountryVisit> trips) async {
    final ids = [for (final t in trips) t.coverPhotoId];
    final results = await Future.wait(
      ids.map((id) => _thumbnail(PhotoIdParams(id))),
    );
    if (isClosed) return;
    final covers = <String, Uint8List>{
      for (var i = 0; i < ids.length; i++)
        if (results[i].toNullable() case final Uint8List bytes) ids[i]: bytes,
    };
    final latest = state;
    if (latest is HomeLoaded) emit(latest.copyWith(covers: covers));
  }
}
