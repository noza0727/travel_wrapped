import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/entities/located_photo.dart';
import 'package:travel_wrapped/domain/usecases/get_country_album.dart';
import 'package:travel_wrapped/domain/usecases/get_photo_thumbnail.dart';
import 'package:travel_wrapped/domain/usecases/get_screen_photo.dart';
import 'package:travel_wrapped/domain/usecases/save_story_edits.dart';
import 'package:travel_wrapped/presentation/features/edit_story/pages/edit_story_page.dart';
import 'package:travel_wrapped/presentation/features/edit_story/bloc/edit_story_cubit.dart';
import 'package:travel_wrapped/presentation/features/edit_story/widgets/photo_thumb.dart';

import '../../fakes/fake_repositories.dart';
import '../../helpers/layout_harness.dart';

const _bali = Country(code: 'ID', name: 'Indonesia');

/// Shows the editor for 3 Bali photos `d1`–`d3`; cover starts as `d1`.
Future<FakeStoryEditsRepository> _pumpEditor(
  WidgetTester tester, {
  Phone? phone,
  double textScale = 1,
}) async {
  final edits = FakeStoryEditsRepository();
  final scans = FakeScanRepository()
    ..saved = LibraryScan(
      scanned: 3,
      total: 3,
      photos: [
        for (var d = 1; d <= 3; d++)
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
  await pumpPage(
    tester,
    BlocProvider(
      create: (_) => EditStoryCubit(
        GetCountryAlbumUseCase(scans, edits),
        SaveStoryEditsUseCase(edits),
        GetPhotoThumbnailUseCase(FakePhotoRepository()),
        GetScreenPhotoUseCase(FakePhotoRepository()),
      )..load('ID'),
      child: const EditStoryPage(code: 'ID'),
    ),
    phone: phone ?? phones.last,
    textScale: textScale,
  );

  return edits;
}

Finder get _inSheet => find.descendant(
  of: find.byType(BottomSheet),
  matching: find.byType(PhotoThumb),
);

void main() {
  setUpAll(loadAppFonts);

  testWidgets('Change cover opens the picker and saves the tapped photo', (
    tester,
  ) async {
    final edits = await _pumpEditor(tester);

    await tester.tap(find.text(AppStrings.changeCover));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.pickCover), findsOneWidget);
    expect(tester.takeException(), isNull);
    expectNoClippedText(tester);

    final inSheet = _inSheet;
    expect(inSheet, findsNWidgets(3));
    await tester.tap(inSheet.last);
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.pickCover), findsNothing);
    expect(edits.stored['ID']?.coverPhotoId, 'd3');
    await tester.scrollUntilVisible(
      find.text(AppStrings.resetStory),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text(AppStrings.resetStory), findsOneWidget);
  });

  testWidgets('holding a photo previews it; "Use this photo" picks it', (
    tester,
  ) async {
    final edits = await _pumpEditor(tester);
    await tester.tap(find.text(AppStrings.changeCover));
    await tester.pumpAndSettle();

    await tester.longPress(_inSheet.at(1));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.usePhoto), findsOneWidget);
    expect(find.text(AppStrings.storyDate(DateTime(2026, 3, 2))), findsWidgets);
    expect(tester.takeException(), isNull);
    expectNoClippedText(tester);

    await tester.tap(find.text(AppStrings.usePhoto));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.usePhoto), findsNothing);
    expect(find.text(AppStrings.pickCover), findsNothing);
    expect(edits.stored['ID']?.coverPhotoId, 'd2');
  });

  testWidgets('the current cover can be previewed but not re-picked', (
    tester,
  ) async {
    final edits = await _pumpEditor(tester);
    await tester.tap(find.text(AppStrings.changeCover));
    await tester.pumpAndSettle();

    await tester.longPress(_inSheet.first);
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.currentCover), findsOneWidget);
    expect(find.text(AppStrings.usePhoto), findsNothing);

    // Tap outside the photo to close, like in Photos.
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    expect(find.text(AppStrings.currentCover), findsNothing);
    expect(find.text(AppStrings.pickCover), findsOneWidget);
    expect(edits.stored, isEmpty);
  });

  for (final phone in phones) {
    for (final scale in textScales) {
      testWidgets('peek fits on ${phone.name}, text ×$scale', (tester) async {
        await _pumpEditor(tester, phone: phone, textScale: scale);
        await tester.tap(find.text(AppStrings.changeCover));
        await tester.pumpAndSettle();
        await tester.longPress(_inSheet.at(1));
        await tester.pumpAndSettle();

        expect(find.text(AppStrings.usePhoto), findsOneWidget);
        expect(tester.takeException(), isNull);
        expectNoClippedText(tester);
      });
    }
  }
}
