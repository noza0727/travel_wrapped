import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/repositories/photo_repository.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Loads one gallery photo big enough to fill the screen.
class GetScreenPhotoUseCase implements UseCase<Uint8List, PhotoIdParams> {
  /// Creates the use case.
  const GetScreenPhotoUseCase(this._repository);

  final PhotoRepository _repository;

  @override
  Future<Either<Failure, Uint8List>> call(PhotoIdParams params) =>
      _repository.screenPhoto(params.photoId);
}
