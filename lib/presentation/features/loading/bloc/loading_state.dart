import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/core/errors/failures.dart';

part 'loading_state.freezed.dart';

/// A country revealed on the Loading screen, with one of its photos.
@freezed
abstract class FoundCountry with _$FoundCountry {
  const factory FoundCountry({required Country country, Uint8List? thumbnail}) =
      _FoundCountry;
}

/// State of the library scan shown on the Loading screen.
@freezed
sealed class LoadingState with _$LoadingState {
  const factory LoadingState.initial() = LoadingInitial;
  const factory LoadingState.scanning({
    required int photoCount,
    required List<FoundCountry> found,
  }) = LoadingScanning;
  const factory LoadingState.done({
    required int photoCount,
    required List<FoundCountry> found,
  }) = LoadingDone;
  const factory LoadingState.empty() = LoadingEmpty;
  const factory LoadingState.error(Failure failure) = LoadingError;
}
