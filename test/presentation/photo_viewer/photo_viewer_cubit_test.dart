import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/pin_photo_choices.dart';
import 'package:travel_wrapped/domain/usecases/get_screen_photo.dart';
import 'package:travel_wrapped/domain/usecases/set_pin_photo.dart';
import 'package:travel_wrapped/presentation/features/photo_viewer/bloc/photo_viewer_cubit.dart';
import 'package:travel_wrapped/presentation/features/photo_viewer/bloc/photo_viewer_state.dart';

import '../../fakes/fake_repositories.dart';

/// Records which photos were loaded; 'gone' is missing from the gallery.
class _Photos extends FakePhotoRepository {
  final asked = <String>[];

  @override
  Future<Either<Failure, Uint8List>> screenPhoto(String photoId) async {
    asked.add(photoId);
    return photoId == 'gone'
        ? const Left(PhotoLibraryFailure('missing'))
        : Right(Uint8List(1));
  }
}

void main() {
  test('loads the photo on screen and its neighbours, each once', () async {
    final photos = _Photos();
    final cubit = PhotoViewerCubit(
      GetScreenPhotoUseCase(photos),
      SetPinPhotoUseCase(FakePinPhotoRepository()),
      photoIds: ['a', 'b', 'gone', 'd'],
      index: 1,
      pinPhotoId: 'a',
    );

    await cubit.load();
    expect(photos.asked, ['a', 'b', 'gone']);
    expect(cubit.state.images.keys, {'a', 'b'});
    expect(cubit.state.failed, {'gone'});

    await cubit.show(2);
    expect(cubit.state.index, 2);
    expect(photos.asked, ['a', 'b', 'gone', 'd']);
    expect(cubit.state, isA<PhotoViewerShowing>());
  });

  test('the photo on screen becomes the pin photo', () async {
    final pins = FakePinPhotoRepository(const PinPhotoChoices(['x', 'a']));
    final cubit = PhotoViewerCubit(
      GetScreenPhotoUseCase(_Photos()),
      SetPinPhotoUseCase(pins),
      photoIds: ['a', 'b', 'c'],
      index: 2,
      pinPhotoId: 'a',
    );

    await cubit.usePinPhoto();

    expect(cubit.state.pinPhotoId, 'c');
    expect(cubit.state.notice, isNotNull);
    expect(pins.saved.ids, ['x', 'c']);
  });
}
