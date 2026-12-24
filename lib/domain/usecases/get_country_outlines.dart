import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/repositories/country_repository.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Returns every country's borders from the bundled file, for drawing maps.
class GetCountryOutlinesUseCase
    implements UseCase<List<CountryOutline>, NoParams> {
  /// Creates the use case.
  const GetCountryOutlinesUseCase(this._countries);

  final CountryRepository _countries;

  @override
  Future<Either<Failure, List<CountryOutline>>> call(NoParams params) =>
      _countries.outlines();
}
