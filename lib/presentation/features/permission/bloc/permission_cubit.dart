import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:travel_wrapped/domain/usecases/open_photo_settings.dart';
import 'package:travel_wrapped/domain/usecases/request_photo_access.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';
import 'package:travel_wrapped/presentation/features/permission/bloc/permission_state.dart';

/// Asks for photo library access after the user has read the explanation.
class PermissionCubit extends Cubit<PermissionState> {
  PermissionCubit(this._requestAccess, this._openSettings)
    : super(const PermissionState.initial());

  final RequestPhotoAccessUseCase _requestAccess;
  final OpenPhotoSettingsUseCase _openSettings;

  /// Shows the OS photo permission prompt.
  Future<void> requestAccess() async {
    emit(const PermissionState.requesting());
    final result = await _requestAccess(const NoParams());
    if (isClosed) return;
    result.fold(
      (failure) => emit(PermissionState.error(failure.message)),
      (access) => emit(
        access.canRead
            ? const PermissionState.granted()
            : const PermissionState.denied(),
      ),
    );
  }

  /// Opens the OS settings so the user can turn photo access on.
  Future<void> openSettings() async {
    final result = await _openSettings(const NoParams());
    if (isClosed) return;
    result.fold(
      (failure) => emit(PermissionState.error(failure.message)),
      (_) => emit(const PermissionState.initial()),
    );
  }
}
