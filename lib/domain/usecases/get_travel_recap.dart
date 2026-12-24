import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/located_photo.dart';
import 'package:travel_wrapped/domain/entities/pin_photo_choices.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/domain/usecases/build_journeys.dart';
import 'package:travel_wrapped/domain/usecases/get_latest_scan.dart';
import 'package:travel_wrapped/domain/usecases/get_pin_photos.dart';
import 'package:travel_wrapped/domain/usecases/get_place_names.dart';
import 'package:travel_wrapped/domain/usecases/recap_builder.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Builds the "Wrapped" recap of every trip. Home is never in a trip, so
/// it is never counted, named or drawn. The adding up is [RecapBuilder].
class GetTravelRecapUseCase implements UseCase<TravelRecap, NoParams> {
  /// Creates the use case.
  const GetTravelRecapUseCase(
    this._journeys,
    this._scan,
    this._pinPhotos,
    this._names,
  );

  final BuildJourneysUseCase _journeys;
  final GetLatestScanUseCase _scan;
  final GetPinPhotosUseCase _pinPhotos;
  final GetPlaceNamesUseCase _names;

  @override
  Future<Either<Failure, TravelRecap>> call(NoParams params) async {
    final (journeys, scan, pins) = await (
      _journeys(const NoParams()),
      _scan(const NoParams()),
      _pinPhotos(const NoParams()),
    ).wait;
    final failure = journeys.getLeft().toNullable();
    if (failure != null) return Left(failure);
    // The photos the user picked for the map stand for places here too.
    final trips = pins
        .getOrElse((_) => PinPhotoChoices.none)
        .applyTo(journeys.getOrElse((_) => const []));
    final points = [
      for (final j in trips)
        for (final s in j.places) s.center,
    ];
    // Names are a nice extra: offline, cities show their country.
    final names = points.isEmpty
        ? const <GeoPoint, String>{}
        : (await _names(PlacePointsParams(points))).getOrElse((_) => const {});
    final photos = scan.fold((_) => const <LocatedPhoto>[], (s) => s.photos);
    return Right(RecapBuilder.build(trips, photos, names));
  }
}
