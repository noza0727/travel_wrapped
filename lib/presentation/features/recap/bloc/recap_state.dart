import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';

part 'recap_state.freezed.dart';

/// The recap's slides, in the order they play.
enum RecapSlide {
  days,
  countries,
  distance,
  cities,
  trip,
  photos,
  busiestDay,
  personality,
  favorite,
  summary,
}

/// State of the full-screen "Wrapped" recap.
@freezed
sealed class RecapState with _$RecapState {
  const factory RecapState.initial() = RecapInitial;
  const factory RecapState.loading() = RecapLoading;
  const factory RecapState.loaded({
    required TravelRecap recap,

    /// The slide on screen.
    @Default(RecapSlide.days) RecapSlide slide,

    /// Photo bytes by gallery photo ID, filled in as they load.
    @Default({}) Map<String, Uint8List> photos,

    /// Country borders for the map slides; empty draws no land.
    @Default([]) List<CountryOutline> outlines,

    /// Where each country's name goes on a map, by country code.
    @Default({}) Map<String, GeoPoint> countryLabels,
  }) = RecapLoaded;
  const factory RecapState.error(String message) = RecapError;
}

/// The slides a recap has data for, in play order.
extension RecapSlides on TravelRecap {
  List<RecapSlide> get slides => [
    for (final slide in RecapSlide.values)
      if (switch (slide) {
        RecapSlide.trip => biggestTrip != null,
        RecapSlide.busiestDay => busiestDay != null,
        RecapSlide.personality => personality != null,
        RecapSlide.favorite => favorite != null,
        RecapSlide.photos => wallPhotoIds.isNotEmpty,
        _ => true,
      })
        slide,
  ];
}
