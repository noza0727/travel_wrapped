import 'dart:typed_data';

import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/photo_access.dart';
import 'package:travel_wrapped/domain/entities/photo_batch.dart';

/// Single entry point for all photo access, so other sources can be added later.
abstract class PhotoRepository {
  /// Asks the OS for photo library access and returns what the user allowed.
  Future<Either<Failure, PhotoAccess>> requestAccess();

  /// Opens the OS settings page where the user can change photo access.
  Future<Either<Failure, Unit>> openSettings();

  /// Reads date and location of every photo, one page at a time.
  Stream<Either<Failure, PhotoBatch>> readLibrary();

  /// Loads an on-device thumbnail for the photo with [photoId]; [small]
  /// gives a tiny one (~120 px) for map pins.
  Future<Either<Failure, Uint8List>> thumbnail(
    String photoId, {
    bool small = false,
  });

  /// Loads a screen-sized on-device image of the photo with [photoId].
  Future<Either<Failure, Uint8List>> screenPhoto(String photoId);
}
