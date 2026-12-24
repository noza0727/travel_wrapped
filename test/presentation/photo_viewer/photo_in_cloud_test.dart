import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/errors/exceptions.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';
import 'package:travel_wrapped/data/datasources/photo_library_data_source.dart';
import 'package:travel_wrapped/data/repositories/photo_repository_impl.dart';
import 'package:travel_wrapped/domain/usecases/get_screen_photo.dart';
import 'package:travel_wrapped/domain/usecases/set_pin_photo.dart';
import 'package:travel_wrapped/presentation/features/photo_viewer/bloc/photo_viewer_cubit.dart';
import 'package:travel_wrapped/presentation/features/photo_viewer/pages/photo_viewer_page.dart';

import '../../fakes/fake_repositories.dart';

final _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGA'
  'WjR9awAAAABJRU5ErkJggg==',
);

/// Every photo is only in iCloud: it loads when [online], else fails.
class _CloudPhotos extends FakePhotoRepository {
  bool online = false;
  int asked = 0;

  /// What a photo fails with while offline.
  Failure failure = const PhotoInCloudFailure('offline');

  @override
  Future<Either<Failure, Uint8List>> screenPhoto(String photoId) async {
    asked++;
    return online ? Right(_png) : Left(failure);
  }
}

/// Photo library whose screen photos fail with [error].
class _FailingLibrary extends PhotoLibraryDataSourceImpl {
  const _FailingLibrary(this.error);

  final PhotoLibraryException error;

  @override
  Future<Uint8List> screenPhoto(String photoId) async => throw error;
}

Future<void> _open(WidgetTester tester, _CloudPhotos photos) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      home: BlocProvider(
        create: (_) => PhotoViewerCubit(
          GetScreenPhotoUseCase(photos),
          SetPinPhotoUseCase(FakePinPhotoRepository()),
          photoIds: ['a'],
          index: 0,
          pinPhotoId: 'a',
        )..load(),
        child: const PhotoViewerPage(title: 'Krabi'),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  testWidgets('offline: says the photo is in iCloud; retry loads it', (
    tester,
  ) async {
    final photos = _CloudPhotos();
    await _open(tester, photos);
    expect(find.text(AppStrings.photoInCloud), findsOneWidget);
    expect(find.text(AppStrings.photoUnavailable), findsNothing);

    // Still offline: the message comes back.
    await tester.tap(find.text(AppStrings.retry));
    await tester.pump();
    expect(photos.asked, 2);
    expect(find.text(AppStrings.photoInCloud), findsOneWidget);

    photos.online = true;
    await tester.tap(find.text(AppStrings.retry));
    await tester.pump();
    expect(find.text(AppStrings.photoInCloud), findsNothing);
    expect(find.byType(Image), findsOneWidget);
  });

  testWidgets('loads by itself once back online, then stops asking', (
    tester,
  ) async {
    final photos = _CloudPhotos();
    await _open(tester, photos);
    await tester.pump(PhotoViewerCubit.retryEvery);
    await tester.pump();
    expect(photos.asked, 2);
    expect(find.text(AppStrings.photoInCloud), findsOneWidget);

    photos.online = true;
    await tester.pump(PhotoViewerCubit.retryEvery);
    await tester.pump();
    expect(find.byType(Image), findsOneWidget);

    await tester.pump(PhotoViewerCubit.retryEvery * 3);
    expect(photos.asked, 3);
  });

  testWidgets('a deleted photo keeps its own message, with no retry', (
    tester,
  ) async {
    await _open(
      tester,
      _CloudPhotos()..failure = const PhotoLibraryFailure('gone'),
    );
    expect(find.text(AppStrings.photoUnavailable), findsOneWidget);
    expect(find.text(AppStrings.retry), findsNothing);
  });

  test('the repository tells iCloud-only photos from missing ones', () async {
    Future<Failure?> failure(PhotoLibraryException e) async =>
        (await PhotoRepositoryImpl(_FailingLibrary(e)).screenPhoto('a'))
            .getLeft()
            .toNullable();

    expect(
      await failure(const PhotoInCloudException()),
      isA<PhotoInCloudFailure>(),
    );
    expect(
      await failure(const PhotoLibraryException()),
      isNot(isA<PhotoInCloudFailure>()),
    );
  });
}
