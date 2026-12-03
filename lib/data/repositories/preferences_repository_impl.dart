import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/exceptions.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/data/datasources/preferences_data_source.dart';
import 'package:travel_wrapped/data/models/trip_preferences_model.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/domain/repositories/preferences_repository.dart';

/// [PreferencesRepository] stored on the device.
class PreferencesRepositoryImpl implements PreferencesRepository {
  const PreferencesRepositoryImpl(this._source);

  final PreferencesDataSource _source;

  @override
  Future<Either<Failure, TripPreferences>> tripPreferences() async {
    try {
      final model = await _source.readTripPreferences();
      return Right(model?.toEntity() ?? const TripPreferences());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveTripPreferences(
    TripPreferences preferences,
  ) async {
    try {
      await _source.writeTripPreferences(
        TripPreferencesModel.fromEntity(preferences),
      );
      return const Right(unit);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }
}
