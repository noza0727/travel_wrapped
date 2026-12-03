import 'package:freezed_annotation/freezed_annotation.dart';

part 'permission_state.freezed.dart';

/// State of the photo permission request.
@freezed
sealed class PermissionState with _$PermissionState {
  const factory PermissionState.initial() = PermissionInitial;
  const factory PermissionState.requesting() = PermissionRequesting;
  const factory PermissionState.granted() = PermissionGranted;
  const factory PermissionState.denied() = PermissionDenied;
  const factory PermissionState.error(String message) = PermissionError;
}
