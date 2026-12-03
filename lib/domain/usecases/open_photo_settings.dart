import 'package:fpdart/fpdart.dart';

import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/repositories/photo_repository.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Opens the OS settings so the user can turn photo access back on.
class OpenPhotoSettingsUseCase implements UseCase<Unit, NoParams> {
  /// Creates the use case.
  const OpenPhotoSettingsUseCase(this._repository);

  final PhotoRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(NoParams params) =>
      _repository.openSettings();
}
