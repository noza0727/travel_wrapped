import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/pin_photo_choices.dart';
import 'package:travel_wrapped/domain/repositories/pin_photo_repository.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Returns the photos the user chose to show on the map.
class GetPinPhotosUseCase implements UseCase<PinPhotoChoices, NoParams> {
  /// Creates the use case.
  const GetPinPhotosUseCase(this._pins);

  final PinPhotoRepository _pins;

  @override
  Future<Either<Failure, PinPhotoChoices>> call(NoParams params) =>
      _pins.choices();
}
