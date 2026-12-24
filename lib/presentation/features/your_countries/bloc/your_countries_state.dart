import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/domain/entities/home_area.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/presentation/common/app_notice.dart';

part 'your_countries_state.freezed.dart';

/// State of the "Your countries" screen: the home question and the
/// include/hide list.
@freezed
sealed class YourCountriesState with _$YourCountriesState {
  const factory YourCountriesState.initial() = YourCountriesInitial;
  const factory YourCountriesState.loading() = YourCountriesLoading;
  const factory YourCountriesState.loaded({
    required HomeArea? home,
    required List<CountryVisit> visits,
    required TripPreferences preferences,

    /// Thumbnail bytes by gallery photo ID; filled in after the list shows.
    required Map<String, Uint8List> thumbnails,

    /// Country borders for the small map around home; empty until loaded.
    @Default(<CountryOutline>[]) List<CountryOutline> outlines,

    /// Whether a home choice is being saved.
    @Default(false) bool savingHome,

    /// One-off message for a snackbar, e.g. when saving failed.
    AppNotice? notice,
  }) = YourCountriesLoaded;
  const factory YourCountriesState.error(Failure failure) = YourCountriesError;
}
