import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/pin_photo_choices.dart';
import 'package:travel_wrapped/domain/repositories/pin_photo_repository.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Shows a chosen photo on the map for one place, or goes back to the
/// automatic photo, and returns the updated choices.
class SetPinPhotoUseCase
    implements UseCase<PinPhotoChoices, SetPinPhotoParams> {
  /// Creates the use case.
  const SetPinPhotoUseCase(this._pins);

  final PinPhotoRepository _pins;

  @override
  Future<Either<Failure, PinPhotoChoices>> call(
    SetPinPhotoParams params,
  ) async {
    final current = await _pins.choices();
    return current.fold(Left.new, (choices) async {
      final next = choices.choose(params.placePhotoIds, params.photoId);
      return (await _pins.save(next)).map((_) => next);
    });
  }
}

/// The place (all its photo IDs) and the photo to show for it; `null`
/// photo means "pick automatically".
class SetPinPhotoParams extends Equatable {
  /// Creates params.
  const SetPinPhotoParams(this.placePhotoIds, this.photoId);

  final List<String> placePhotoIds;
  final String? photoId;

  @override
  List<Object?> get props => [placePhotoIds, photoId];
}
