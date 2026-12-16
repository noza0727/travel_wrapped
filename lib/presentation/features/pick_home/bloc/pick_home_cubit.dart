import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/usecases/choose_home.dart';
import 'package:travel_wrapped/domain/usecases/find_country.dart';
import 'package:travel_wrapped/domain/usecases/get_country_outlines.dart';
import 'package:travel_wrapped/domain/usecases/get_latest_scan.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';
import 'package:travel_wrapped/presentation/features/pick_home/bloc/pick_home_state.dart';

/// Lets the user tap where they live on an offline map and saves it.
class PickHomeCubit extends Cubit<PickHomeState> {
  PickHomeCubit(
    this._getOutlines,
    this._getScan,
    this._findCountry,
    this._chooseHome,
  ) : super(const PickHomeState.initial());

  final GetCountryOutlinesUseCase _getOutlines;
  final GetLatestScanUseCase _getScan;
  final FindCountryUseCase _findCountry;
  final ChooseHomeUseCase _chooseHome;

  /// Loads the borders and opens the map at the detected home, if any.
  Future<void> load() async {
    emit(const PickHomeState.loading());
    final outlines = await _getOutlines(const NoParams());
    final scan = await _getScan(const NoParams());
    if (isClosed) return;
    outlines.match(
      (failure) => emit(PickHomeState.error(failure.message)),
      (o) => emit(
        PickHomeState.ready(
          outlines: o,
          start: scan.toNullable()?.home?.center,
        ),
      ),
    );
  }

  /// Puts the home dot at [point] and finds its country.
  Future<void> pick(GeoPoint point) async {
    final current = state;
    if (current is! PickHomeReady || current.saving) return;
    emit(
      current.copyWith(
        picked: point,
        pickedCountry: null,
        onWater: false,
        notice: null,
      ),
    );
    final found = await _findCountry(point);
    if (isClosed) return;
    final latest = state;
    if (latest is! PickHomeReady || latest.picked != point) return;
    found.match(
      (_) => emit(latest.copyWith(notice: AppStrings.saveFailed)),
      (country) => emit(
        latest.copyWith(pickedCountry: country, onWater: country == null),
      ),
    );
  }

  /// Saves the picked point as home.
  Future<void> save() async {
    final current = state;
    if (current is! PickHomeReady || current.saving) return;
    final point = current.picked;
    if (point == null || current.pickedCountry == null) return;
    emit(current.copyWith(saving: true, notice: null));
    final result = await _chooseHome(HomeAt(point));
    if (isClosed) return;
    result.match((_) {
      final latest = state;
      if (latest is PickHomeReady) {
        emit(latest.copyWith(saving: false, notice: AppStrings.saveFailed));
      }
    }, (_) => emit(const PickHomeState.saved()));
  }
}
