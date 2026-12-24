import 'dart:typed_data';

import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/repositories/photo_repository.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Loads an on-device thumbnail for one gallery photo.
class GetPhotoThumbnailUseCase implements UseCase<Uint8List, PhotoIdParams> {
  /// Creates the use case.
  const GetPhotoThumbnailUseCase(this._repository);

  final PhotoRepository _repository;

  @override
  Future<Either<Failure, Uint8List>> call(PhotoIdParams params) =>
      _repository.thumbnail(params.photoId, small: params.small);
}

/// Identifies one gallery photo.
class PhotoIdParams extends Equatable {
  /// Creates params for [photoId]; [small] asks for a map-pin size.
  const PhotoIdParams(this.photoId, {this.small = false});

  final String photoId;

  /// Whether a tiny (~120 px) thumbnail is enough.
  final bool small;

  @override
  List<Object?> get props => [photoId, small];
}
