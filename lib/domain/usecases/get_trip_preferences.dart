import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/domain/repositories/preferences_repository.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Loads which countries and whether home the user wants to include.
class GetTripPreferencesUseCase implements UseCase<TripPreferences, NoParams> {
  /// Creates the use case.
  const GetTripPreferencesUseCase(this._repository);

  final PreferencesRepository _repository;

  @override
  Future<Either<Failure, TripPreferences>> call(NoParams params) =>
      _repository.tripPreferences();
}
