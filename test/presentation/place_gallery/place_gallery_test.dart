import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/pin_photo_choices.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_pin_photos.dart';
import 'package:travel_wrapped/domain/usecases/set_pin_photo.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/bloc/place_gallery_cubit.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/pages/place_gallery_page.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/widgets/gallery_thumb.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/widgets/pin_badge.dart';

import '../../fakes/fake_repositories.dart';
import '../../helpers/layout_harness.dart';

/// Records which thumbnails were asked for, and at what size.
class _Photos extends FakePhotoRepository {
  final asked = <(String, bool)>[];

  @override
  Future<Either<Failure, Uint8List>> thumbnail(
    String photoId, {
    bool small = false,
  }) async {
    asked.add((photoId, small));
    return Right(Uint8List(1));
  }
}

PlaceGalleryCubit _cubit(
  List<String> photoIds, {
  _Photos? photos,
  FakePinPhotoRepository? pins,
  String automatic = 'a',
}) {
  final p = pins ?? FakePinPhotoRepository();
  return PlaceGalleryCubit(
    GetPhotoThumbnailUseCase(photos ?? _Photos()),
    GetPinPhotosUseCase(p),
    SetPinPhotoUseCase(p),
    photoIds,
    automatic,
  );
}

void main() {
  setUpAll(loadAppFonts);

  test('loads each grid thumbnail once, at grid size', () async {
    final photos = _Photos();
    final cubit = _cubit(['a', 'b'], photos: photos);

    await cubit.loadThumbnail('a');
    await cubit.loadThumbnail('a');
    await cubit.loadThumbnail('b');

    expect(photos.asked, [('a', false), ('b', false)]);
    expect(cubit.state.thumbnails.keys, {'a', 'b'});
  });

  test('shows the automatic pin photo until one is chosen', () async {
    final cubit = _cubit(['a', 'b', 'c']);
    await cubit.loadPin();
    expect(cubit.state.pinPhotoId, 'a');
    expect(cubit.state.pinChosen, isFalse);
  });

  test('a chosen pin photo is saved, and automatic undoes it', () async {
    final pins = FakePinPhotoRepository(const PinPhotoChoices(['h1']));
    final cubit = _cubit(['a', 'b', 'c'], pins: pins);
    await cubit.loadPin();

    await cubit.usePinPhoto('c');
    expect(cubit.state.pinPhotoId, 'c');
    expect(cubit.state.pinChosen, isTrue);
    expect(pins.saved.ids, ['h1', 'c']);

    await cubit.useAutomatic();
    expect(cubit.state.pinPhotoId, 'a');
    expect(cubit.state.pinChosen, isFalse);
    expect(pins.saved.ids, ['h1']);
  });

  test('loadPin reads a choice made in the viewer', () async {
    final pins = FakePinPhotoRepository();
    final cubit = _cubit(['a', 'b'], pins: pins);
    await cubit.loadPin();
    pins.saved = const PinPhotoChoices(['b']);
    await cubit.loadPin();
    expect(cubit.state.pinPhotoId, 'b');
  });

  for (final phone in phones) {
    for (final scale in textScales) {
      testWidgets('grid fits on ${phone.name}, text ×$scale', (tester) async {
        await pumpPage(
          tester,
          BlocProvider(
            create: (_) =>
                _cubit([for (var i = 0; i < 40; i++) 'p$i'], automatic: 'p0')
                  ..loadPin(),
            child: const PlaceGalleryPage(
              title: 'Kuala Lumpur',
              subtitle: 'Mar 10–11 · 40 photos',
            ),
          ),
          phone: phone,
          textScale: scale,
        );
        await tester.pump();
        expect(find.byType(GalleryThumb), findsWidgets);
        expect(find.byType(PinBadge), findsNWidgets(2));
        expect(tester.takeException(), isNull);
      });
    }
  }
}
