import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';

part 'pick_home_state.freezed.dart';

/// State of the "Pick home on the map" screen.
@freezed
sealed class PickHomeState with _$PickHomeState {
  const factory PickHomeState.initial() = PickHomeInitial;
  const factory PickHomeState.loading() = PickHomeLoading;
  const factory PickHomeState.ready({
    required List<CountryOutline> outlines,

    /// Where the map opens: the detected home, or `null` for the world.
    required GeoPoint? start,

    /// The point the user tapped, if any.
    GeoPoint? picked,

    /// Country under [picked]; `null` while unknown or on water.
    Country? pickedCountry,

    /// Whether the last tap landed in open sea.
    @Default(false) bool onWater,
    @Default(false) bool saving,

    /// One-off message for a snackbar, e.g. when saving failed.
    String? notice,
  }) = PickHomeReady;

  /// Home was saved; the page closes.
  const factory PickHomeState.saved() = PickHomeSaved;
  const factory PickHomeState.error(String message) = PickHomeError;
}
