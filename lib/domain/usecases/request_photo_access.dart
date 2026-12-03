import 'package:fpdart/fpdart.dart';

import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/photo_access.dart';
import 'package:travel_wrapped/domain/repositories/photo_repository.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Asks the user for permission to read their photo library.
class RequestPhotoAccessUseCase implements UseCase<PhotoAccess, NoParams> {
  /// Creates the use case.
  const RequestPhotoAccessUseCase(this._repository);

  final PhotoRepository _repository;

  @override
  Future<Either<Failure, PhotoAccess>> call(NoParams params) =>
      _repository.requestAccess();
}
