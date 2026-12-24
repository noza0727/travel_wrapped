import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/exceptions.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/data/datasources/photo_library_data_source.dart';
import 'package:travel_wrapped/data/models/library_photo_model.dart';
import 'package:travel_wrapped/domain/entities/photo_access.dart';
import 'package:travel_wrapped/domain/entities/photo_batch.dart';
import 'package:travel_wrapped/domain/repositories/photo_repository.dart';

/// [PhotoRepository] that reads the on-device photo library.
class PhotoRepositoryImpl implements PhotoRepository {
  const PhotoRepositoryImpl(this._library);

  final PhotoLibraryDataSource _library;

  @override
  Future<Either<Failure, PhotoAccess>> requestAccess() =>
      _guard(_library.requestAccess);

  @override
  Future<Either<Failure, Unit>> openSettings() => _guard(() async {
    await _library.openSettings();
    return unit;
  });

  @override
  Stream<Either<Failure, PhotoBatch>> readLibrary() async* {
    try {
      await for (final page in _library.readLibrary()) {
        yield Right(
          PhotoBatch(
            photos: [for (final m in page.photos) m.toEntity()],
            scanned: page.scanned,
            total: page.total,
          ),
        );
      }
    } on PhotoLibraryException catch (e) {
      yield Left(PhotoLibraryFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Uint8List>> thumbnail(
    String photoId, {
    bool small = false,
  }) => _guard(() => _library.thumbnail(photoId, small: small));

  @override
  Future<Either<Failure, Uint8List>> screenPhoto(String photoId) =>
      _guard(() => _library.screenPhoto(photoId));

  static Future<Either<Failure, T>> _guard<T>(Future<T> Function() run) async {
    try {
      return Right(await run());
    } on PhotoInCloudException catch (e) {
      return Left(PhotoInCloudFailure(e.message));
    } on PhotoLibraryException catch (e) {
      return Left(PhotoLibraryFailure(e.message));
    }
  }
}
