import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/config/trip_rules.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/repositories/place_name_repository.dart';
import 'package:travel_wrapped/domain/repositories/scan_repository.dart';
import 'package:travel_wrapped/domain/usecases/trip_analysis.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Names places away from home. Points near home are dropped before any
/// lookup, so home never reaches a geocoder or, later, the backend.
class GetPlaceNamesUseCase
    implements UseCase<Map<GeoPoint, String>, PlacePointsParams> {
  /// Creates the use case.
  const GetPlaceNamesUseCase(this._names, this._scans);

  final PlaceNameRepository _names;
  final ScanRepository _scans;

  @override
  Future<Either<Failure, Map<GeoPoint, String>>> call(
    PlacePointsParams params,
  ) async {
    final home = (await _scans.latest()).toNullable()?.home?.center;
    final away = [
      for (final p in params.points)
        if (home == null ||
            TripAnalysis.distanceKm(home, p) > TripRules.current.homeRadiusKm)
          p,
    ];
    if (away.isEmpty) return const Right({});
    return _names.names(away);
  }
}

/// Points to name.
class PlacePointsParams extends Equatable {
  /// Creates params for [points].
  const PlacePointsParams(this.points);

  final List<GeoPoint> points;

  @override
  List<Object?> get props => [points];
}
