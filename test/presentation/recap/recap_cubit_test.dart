import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/domain/usecases/get_country_outlines.dart';
import 'package:travel_wrapped/domain/usecases/get_map_details.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_screen_photo.dart';
import 'package:travel_wrapped/presentation/features/recap/bloc/recap_cubit.dart';
import 'package:travel_wrapped/presentation/features/recap/bloc/recap_state.dart';

import '../../fakes/fake_repositories.dart';
import '../../helpers/recap_fixtures.dart';

void main() {
  test('loads the recap and every photo its slides show', () async {
    final cubit = recapCubit(bigRecap);
    await pumpEventQueue();

    final state = cubit.state as RecapLoaded;
    expect(state.recap, bigRecap);
    expect(state.slide, RecapSlide.days);
    expect(
      state.photos.keys,
      containsAll([
        'a',
        'b',
        'city99',
        'city0',
        'w23',
        ...bigRecap.busiestDay!.photoIds,
      ]),
    );
  });

  test('steps through the slides and stops at both ends', () async {
    final cubit = recapCubit(bigRecap);
    await pumpEventQueue();
    RecapSlide slide() => (cubit.state as RecapLoaded).slide;

    cubit.previous();
    expect(slide(), RecapSlide.days);
    for (var i = 0; i < 20; i++) {
      cubit.next();
    }
    expect(slide(), RecapSlide.summary);
    cubit.previous();
    expect(slide(), RecapSlide.favorite);
  });

  test('skips slides without data', () {
    const recap = TravelRecap(
      dayCount: 3,
      tripCount: 1,
      photoCount: 0,
      distanceKm: 10,
      flightCount: 0,
      roadCount: 1,
      countries: [],
      cities: [],
      featuredCities: [],
      favorite: null,
      biggestTrip: null,
      busiestDay: null,
      hourCounts: [],
      highlightPhotoIds: [],
      wallPhotoIds: [],
      firstYear: 2025,
    );

    expect(recap.slides, [
      RecapSlide.days,
      RecapSlide.countries,
      RecapSlide.distance,
      RecapSlide.cities,
      RecapSlide.summary,
    ]);
  });

  test('shows the error when the recap fails', () async {
    final cubit = RecapCubit(
      FixedRecapUseCase(const Left(CacheFailure('no scan'))),
      GetCountryOutlinesUseCase(FakeCountryRepository(const {})),
      GetMapDetailsUseCase(FakeMapDetailsRepository()),
      GetPhotoThumbnailUseCase(FakePhotoRepository()),
      GetScreenPhotoUseCase(FakePhotoRepository()),
    );

    await cubit.load();

    expect(cubit.state, const RecapState.error('no scan'));
  });

  test('knows where each country name goes, and works without', () async {
    const vincent = GeoPoint(13.2, -61.2);
    RecapCubit cubitWith(FakeMapDetailsRepository details) => RecapCubit(
      FixedRecapUseCase(Right(bigRecap)),
      GetCountryOutlinesUseCase(FakeCountryRepository(const {})),
      GetMapDetailsUseCase(details),
      GetPhotoThumbnailUseCase(FakePhotoRepository()),
      GetScreenPhotoUseCase(FakePhotoRepository()),
    );
    final named = cubitWith(
      FakeMapDetailsRepository(
        fixed: const MapDetails(
          labels: [
            MapLabel(
              name: 'Saint Vincent',
              point: vincent,
              minZoom: 2,
              kind: MapLabelKind.country,
              countryCode: 'VC',
            ),
            MapLabel(
              name: 'Bangkok',
              point: GeoPoint(13.7, 100.5),
              minZoom: 2,
              kind: MapLabelKind.capital,
            ),
          ],
          rivers: [],
          lakes: [],
        ),
      ),
    );
    final unnamed = cubitWith(
      FakeMapDetailsRepository(failure: const CacheFailure('no file')),
    );

    await (named.load(), unnamed.load()).wait;

    expect((named.state as RecapLoaded).countryLabels, {'VC': vincent});
    expect((unnamed.state as RecapLoaded).countryLabels, isEmpty);
  });
}
