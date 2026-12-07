import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/entities/located_photo.dart';
import 'package:travel_wrapped/domain/usecases/get_country_album.dart';
import 'package:travel_wrapped/domain/usecases/get_country_story.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_screen_photo.dart';
import 'package:travel_wrapped/presentation/features/country_story/bloc/country_story_cubit.dart';

import '../fakes/fake_repositories.dart';

const _bali = Country(code: 'ID', name: 'Indonesia');

/// A story cubit for Indonesia with [photos] photos `p0`, `p1`… on
/// consecutive days, loading images from [source].
CountryStoryCubit storyCubit({int photos = 3, FakePhotoRepository? source}) {
  source ??= FakePhotoRepository();
  final scans = FakeScanRepository()
    ..saved = LibraryScan(
      scanned: photos,
      total: photos,
      photos: [
        for (var i = 0; i < photos; i++)
          LocatedPhoto(
            id: 'p$i',
            takenAt: DateTime(2026, 3, 1 + i),
            location: const GeoPoint(-8.5, 115.3),
            country: _bali,
          ),
      ],
      home: null,
      visits: const [],
      photosWithoutLocation: 0,
      isComplete: true,
    );
  return CountryStoryCubit(
    GetCountryStoryUseCase(
      GetCountryAlbumUseCase(scans, FakeStoryEditsRepository()),
    ),
    GetScreenPhotoUseCase(source),
    GetPhotoThumbnailUseCase(source),
  );
}
