import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/presentation/common/app_notice.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/entities/located_photo.dart';
import 'package:travel_wrapped/domain/entities/story_edits.dart';
import 'package:travel_wrapped/domain/usecases/get_country_album.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_screen_photo.dart';
import 'package:travel_wrapped/domain/usecases/save_story_edits.dart';
import 'package:travel_wrapped/presentation/features/edit_story/bloc/edit_story_cubit.dart';
import 'package:travel_wrapped/presentation/features/edit_story/bloc/edit_story_state.dart';

import '../../fakes/fake_repositories.dart';

const _bali = Country(code: 'ID', name: 'Indonesia');

/// 12 photos on 12 days: the automatic story keeps 10 of them.
LibraryScan _scan() => LibraryScan(
  scanned: 12,
  total: 12,
  photos: [
    for (var d = 1; d <= 12; d++)
      LocatedPhoto(
        id: 'd$d',
        takenAt: DateTime(2026, 3, d),
        location: const GeoPoint(-8.5, 115.3),
        country: _bali,
      ),
  ],
  home: null,
  visits: const [],
  photosWithoutLocation: 0,
  isComplete: true,
);

Future<(EditStoryCubit, FakeStoryEditsRepository)> _loaded() async {
  final edits = FakeStoryEditsRepository();
  final scans = FakeScanRepository()..saved = _scan();
  final cubit = EditStoryCubit(
    GetCountryAlbumUseCase(scans, edits),
    SaveStoryEditsUseCase(edits),
    GetPhotoThumbnailUseCase(FakePhotoRepository()),
    GetScreenPhotoUseCase(FakePhotoRepository()),
  );
  await cubit.load('ID');
  return (cubit, edits);
}

List<String> _story(EditStoryCubit c) => [
  for (final m in (c.state as EditStoryLoaded).album.story) m.photoId,
];

void main() {
  test('picking a cover saves it and shows it', () async {
    final (cubit, edits) = await _loaded();
    await cubit.setCover('d7');
    expect((cubit.state as EditStoryLoaded).album.coverPhotoId, 'd7');
    expect(edits.stored['ID']?.coverPhotoId, 'd7');
  });

  test('remove, replace and add keep the story in date order', () async {
    final (cubit, edits) = await _loaded();
    final auto = _story(cubit);
    expect(auto, hasLength(GetCountryAlbumUseCase.maxMoments));

    await cubit.removePhoto(auto.last);
    expect(_story(cubit), auto.sublist(0, auto.length - 1));

    final unused = {for (var d = 1; d <= 12; d++) 'd$d'}
        .difference(_story(cubit).toSet())
        .toList();
    await cubit.replacePhoto(auto.first, unused.first);
    expect(_story(cubit), isNot(contains(auto.first)));
    expect(_story(cubit), contains(unused.first));

    await cubit.addPhoto(unused.last);
    expect(_story(cubit), contains(unused.last));
    expect(_story(cubit), hasLength(GetCountryAlbumUseCase.maxMoments));
    final dates = [
      for (final m in (cubit.state as EditStoryLoaded).album.story) m.takenAt,
    ];
    expect(dates, [...dates]..sort());
    expect(edits.stored['ID']?.photoIds, isNotNull);
  });

  test('cannot add past the longest story or remove the last photo', () async {
    final (cubit, _) = await _loaded();
    final before = _story(cubit);
    await cubit.addPhoto('d12');
    expect(_story(cubit), before);

    for (final id in before.skip(1)) {
      await cubit.removePhoto(id);
    }
    expect(_story(cubit), [before.first]);
    await cubit.removePhoto(before.first);
    expect(_story(cubit), [before.first]);
  });

  test('reset goes back to the automatic story and cover', () async {
    final (cubit, edits) = await _loaded();
    final auto = _story(cubit);
    await cubit.setCover('d5');
    await cubit.removePhoto(auto.first);
    await cubit.reset();
    expect(_story(cubit), auto);
    expect(edits.stored, isEmpty);
    expect((cubit.state as EditStoryLoaded).album.edits, const StoryEdits());
  });

  test('a failed save keeps things as they were and says so', () async {
    final (cubit, edits) = await _loaded();
    edits.failSave = true;
    final before = (cubit.state as EditStoryLoaded).album;
    await cubit.setCover('d9');
    final state = cubit.state as EditStoryLoaded;
    expect(state.album, before);
    expect(state.notice, AppNotice.saveFailed);
  });
}
