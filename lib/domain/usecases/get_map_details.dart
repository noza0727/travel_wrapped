import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';
import 'package:travel_wrapped/domain/repositories/map_details_repository.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Returns the names, rivers and lakes drawn on the base map.
class GetMapDetailsUseCase implements UseCase<MapDetails, NoParams> {
  /// Creates the use case.
  const GetMapDetailsUseCase(this._details);

  final MapDetailsRepository _details;

  @override
  Future<Either<Failure, MapDetails>> call(NoParams params) =>
      _details.details();
}
