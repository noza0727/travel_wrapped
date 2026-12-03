import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';

/// Stores the user's choices on the device.
abstract class PreferencesRepository {
  /// Returns saved preferences, or defaults if nothing was saved yet.
  Future<Either<Failure, TripPreferences>> tripPreferences();

  /// Saves [preferences].
  Future<Either<Failure, Unit>> saveTripPreferences(
    TripPreferences preferences,
  );
}
