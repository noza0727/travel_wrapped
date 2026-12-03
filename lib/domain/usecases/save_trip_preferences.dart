import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/domain/repositories/preferences_repository.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Saves which countries and whether home the user wants to include.
class SaveTripPreferencesUseCase implements UseCase<Unit, TripPreferences> {
  /// Creates the use case.
  const SaveTripPreferencesUseCase(this._repository);

  final PreferencesRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(TripPreferences params) =>
      _repository.saveTripPreferences(params);
}
