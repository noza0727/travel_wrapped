import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/exceptions.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/data/datasources/preferences_data_source.dart';
import 'package:travel_wrapped/domain/entities/pin_photo_choices.dart';
import 'package:travel_wrapped/domain/repositories/pin_photo_repository.dart';

/// [PinPhotoRepository] on the device (`pin_photos_v1`). Temporary until
/// choices sync with the backend; see docs/backend-migration.md.
class PinPhotoRepositoryImpl implements PinPhotoRepository {
  const PinPhotoRepositoryImpl(this._prefs);

  final PreferencesDataSource _prefs;

  @override
  Future<Either<Failure, PinPhotoChoices>> choices() async {
    try {
      return Right(PinPhotoChoices(await _prefs.readPinPhotos()));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Unit>> save(PinPhotoChoices choices) async {
    try {
      await _prefs.writePinPhotos(choices.ids);
      return const Right(unit);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }
}
