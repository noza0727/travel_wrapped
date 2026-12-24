import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/pin_photo_choices.dart';

/// Stores which photo the user chose to show on the map for each place.
/// On the device for now; see docs/backend-migration.md.
abstract class PinPhotoRepository {
  /// Returns the saved choices, or none if nothing was chosen yet.
  Future<Either<Failure, PinPhotoChoices>> choices();

  /// Saves [choices].
  Future<Either<Failure, Unit>> save(PinPhotoChoices choices);
}
