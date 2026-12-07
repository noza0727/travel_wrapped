import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/story_moment.dart';
import 'package:travel_wrapped/domain/usecases/get_country_album.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Returns the date-ordered photo story of one country.
class GetCountryStoryUseCase
    implements UseCase<CountryStory, CountryCodeParams> {
  /// Creates the use case.
  const GetCountryStoryUseCase(this._album);

  final GetCountryAlbumUseCase _album;

  @override
  Future<Either<Failure, CountryStory>> call(CountryCodeParams params) async =>
      (await _album(params))
          .map((a) => CountryStory(country: a.country, moments: a.story));
}
