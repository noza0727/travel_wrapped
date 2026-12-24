import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/domain/usecases/build_journeys.dart';
import 'package:travel_wrapped/domain/usecases/get_country_outlines.dart';
import 'package:travel_wrapped/domain/usecases/get_map_details.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_screen_photo.dart';
import 'package:travel_wrapped/domain/usecases/get_travel_recap.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';
import 'package:travel_wrapped/presentation/features/recap/bloc/recap_cubit.dart';
import 'package:travel_wrapped/presentation/features/recap/bloc/recap_state.dart';

import '../fakes/fake_repositories.dart';
import 'journey_fixtures.dart';

/// Answers with a fixed recap (or failure) instead of building one.
class FixedRecapUseCase implements GetTravelRecapUseCase {
  FixedRecapUseCase(this.result);

  final Either<Failure, TravelRecap> result;

  @override
  Future<Either<Failure, TravelRecap>> call(NoParams params) async => result;
}

const _vc = Country(code: 'VC', name: 'Saint Vincent and the Grenadines');
const _cd = Country(code: 'CD', name: 'Democratic Republic of the Congo');

RecapCity _city(int i, Country country, String name, int days) => RecapCity(
  name: name,
  country: country,
  dayCount: days,
  photoCount: days * 40,
  photoId: 'city$i',
  location: GeoPoint(i * 7.0, i * 20.0 - 60),
);

/// A real three-stop trip (Penang → Kuala Lumpur → Krabi) with the
/// longest title a trip can have.
Journey _trip() {
  final j = BuildJourneysUseCase.build(
    [
      ...stay(penang, DateTime(2025, 6, 1), 3),
      ...stay(kualaLumpur, DateTime(2025, 6, 4), 3),
      ...stay(krabi, DateTime(2025, 6, 7), 3),
    ],
    home,
    const TripPreferences(),
  ).single;
  return Journey(
    id: j.id,
    startedAt: j.startedAt,
    endedAt: j.endedAt,
    stops: j.stops,
    legs: j.legs,
    distanceKm: 123456,
    countries: j.countries,
    title: 'Saint Vincent and the Grenadines, Bosnia and Herzegovina and more',
  );
}

/// Worst case for layout: huge numbers, long names, many countries.
final bigRecap = TravelRecap(
  dayCount: 1234,
  tripCount: 87,
  photoCount: 98765,
  distanceKm: 1234567,
  flightCount: 345,
  roadCount: 1234,
  countries: [for (var i = 0; i < 20; i++) i.isEven ? _vc : _cd],
  cities: [
    for (var i = 0; i < 12; i++)
      _city(i, i.isEven ? _vc : _cd, 'Llanfairpwllgwyngyll Town $i', i + 1),
  ],
  featuredCities: [
    for (var i = 0; i < 6; i++)
      _city(i, i.isEven ? _vc : _cd, 'Llanfairpwllgwyngyll Town $i', i + 1),
  ],
  favorite: _city(99, _vc, 'Saint Vincent and the Grenadines', 365),
  biggestTrip: RecapTrip(
    journey: _trip(),
    placeNames: const [
      'Llanfairpwllgwyngyll',
      'Kuala Lumpur',
      'Taumatawhakatangihangakoauauotamatea',
    ],
  ),
  busiestDay: RecapDay(
    date: DateTime(2025, 12, 28),
    photoCount: 1234,
    place: 'Taumatawhakatangihangakoauauotamatea',
    country: _vc,
    photoIds: const ['d1', 'd2', 'd3'],
  ),
  hourCounts: [for (var h = 0; h < 24; h++) h == 18 ? 90 : h],
  highlightPhotoIds: const ['a', 'b', 'c', 'd', 'e', 'f'],
  wallPhotoIds: [for (var i = 0; i < 24; i++) 'w$i'],
  firstYear: 2009,
);

/// A recap cubit showing [recap], moved on to [slide] once loaded.
RecapCubit recapCubit(TravelRecap recap, {RecapSlide? slide}) {
  final cubit = RecapCubit(
    FixedRecapUseCase(Right(recap)),
    GetCountryOutlinesUseCase(FakeCountryRepository(const {})),
    GetMapDetailsUseCase(FakeMapDetailsRepository()),
    GetPhotoThumbnailUseCase(FakePhotoRepository()),
    GetScreenPhotoUseCase(FakePhotoRepository()),
  );
  cubit.load().then((_) {
    final steps = slide == null ? 0 : recap.slides.indexOf(slide);
    for (var i = 0; i < steps; i++) {
      cubit.next();
    }
  });
  return cubit;
}
