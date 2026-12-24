import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/core/errors/failures.dart';

part 'home_state.freezed.dart';

/// State of the Home screen's country trip cards.
@freezed
sealed class HomeState with _$HomeState {
  const factory HomeState.initial() = HomeInitial;
  const factory HomeState.loading() = HomeLoading;
  const factory HomeState.loaded({
    required List<CountryVisit> trips,

    /// Cover photo bytes by gallery photo ID; filled in after the cards show.
    required Map<String, Uint8List> covers,
  }) = HomeLoaded;
  const factory HomeState.error(Failure failure) = HomeError;
}
