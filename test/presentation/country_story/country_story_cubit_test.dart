import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/presentation/features/country_story/bloc/country_story_cubit.dart';
import 'package:travel_wrapped/presentation/features/country_story/bloc/country_story_state.dart';

import '../../fakes/fake_repositories.dart';
import '../../helpers/story_fixtures.dart';

CountryStoryPlaying _playing(CountryStoryCubit c) =>
    c.state as CountryStoryPlaying;

void main() {
  test('starts on the first photo and loads previews and images', () async {
    final cubit = storyCubit();
    await cubit.load('ID');
    final s = _playing(cubit);
    expect(s.index, 0);
    expect(s.previews.keys, unorderedEquals(['p0', 'p1', 'p2']));
    expect(s.images.keys, ['p0', 'p1', 'p2']);
    expect(s.currentReady, isTrue);
  });

  test('steps forward and back, then finishes after the last', () async {
    final cubit = storyCubit();
    await cubit.load('ID');
    cubit
      ..previous()
      ..next()
      ..next();
    expect(_playing(cubit).index, 2);
    cubit.previous();
    expect(_playing(cubit).index, 1);
    cubit
      ..next()
      ..next();
    expect(cubit.state, isA<CountryStoryFinished>());
  });

  test('shows the preview but is not ready until the sharp photo', () async {
    final photos = SlowPhotos();
    final cubit = storyCubit(source: photos);
    unawaited(cubit.load('ID'));
    await pumpEventQueue();

    expect(_playing(cubit).currentImage, isNotNull);
    expect(_playing(cubit).currentReady, isFalse);

    photos.arrive('p0');
    await pumpEventQueue();
    expect(_playing(cubit).currentReady, isTrue);
  });

  test('a failed download still lets the story move on', () async {
    final photos = SlowPhotos();
    final cubit = storyCubit(source: photos);
    unawaited(cubit.load('ID'));
    await pumpEventQueue();

    photos.fail('p0');
    await pumpEventQueue();
    expect(_playing(cubit).currentReady, isTrue);
    expect(_playing(cubit).currentImage, isNotNull);
  });

  test('downloads one at a time, the photo on screen first', () async {
    final photos = SlowPhotos();
    final cubit = storyCubit(photos: 5, source: photos);
    unawaited(cubit.load('ID'));
    await pumpEventQueue();
    expect(photos.requested, ['p0']);

    cubit
      ..next()
      ..next()
      ..next();
    photos.arrive('p0');
    await pumpEventQueue();
    expect(photos.requested, ['p0', 'p3']);

    photos.arrive('p3');
    await pumpEventQueue();
    expect(photos.requested, ['p0', 'p3', 'p4']);
    await cubit.close();
  });

  test('unknown country shows an error', () async {
    final cubit = storyCubit();
    await cubit.load('XX');
    expect(cubit.state, isA<CountryStoryError>());
  });
}
