import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/l10n/app_localizations.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';

/// A phone screen to lay pages out on: logical size plus system insets.
typedef Phone = ({String name, Size size, double top, double bottom});

/// Smallest supported phones up to a typical modern one.
const phones = <Phone>[
  (name: 'iPhone SE 1st gen', size: Size(320, 568), top: 20, bottom: 0),
  (name: 'small Android', size: Size(360, 640), top: 24, bottom: 48),
  (name: 'iPhone 14', size: Size(390, 844), top: 47, bottom: 34),
];

/// Default text, and a large accessibility setting users really pick.
const textScales = [1.0, 1.5];

/// Loads the real Nunito files so text is measured like on a device
/// (the default test font is much wider and would give false overflows).
Future<void> loadAppFonts() async {
  final loader = FontLoader('Nunito');
  for (final weight in ['SemiBold', 'Bold', 'ExtraBold', 'Black']) {
    loader.addFont(rootBundle.load('assets/fonts/Nunito-$weight.ttf'));
  }
  await loader.load();
}

/// Shows [page] full-screen on [phone] in [locale], with text scaled by
/// [textScale].
Future<void> pumpPage(
  WidgetTester tester,
  Widget page, {
  required Phone phone,
  required double textScale,
  Locale locale = const Locale('en'),
}) async {
  const ratio = 3.0;
  tester.view
    ..devicePixelRatio = ratio
    ..physicalSize = phone.size * ratio
    ..padding = FakeViewPadding(
      top: phone.top * ratio,
      bottom: phone.bottom * ratio,
    )
    ..viewPadding = FakeViewPadding(
      top: phone.top * ratio,
      bottom: phone.bottom * ratio,
    );
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

  await tester.pumpWidget(
    MaterialApp.router(
      theme: AppTheme.light(),
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      routerConfig: GoRouter(
        routes: [GoRoute(path: '/', builder: (_, _) => page)],
      ),
    ),
  );
  // Let async loads and entrance animations finish; some pages animate
  // forever, so settle by time instead of pumpAndSettle.
  for (var i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 500));
  }
}

/// Fails if any text is taller than the box it was given, i.e. cut off.
/// Texts with `maxLines` are skipped: they truncate on purpose.
void expectNoClippedText(WidgetTester tester) {
  for (final paragraph
      in tester.allRenderObjects.whereType<RenderParagraph>()) {
    if (paragraph.maxLines != null || !paragraph.hasSize) continue;
    // +1px: re-measuring at the exact fractional width can wrap the last
    // glyph purely from rounding.
    final needed = paragraph.getMaxIntrinsicHeight(paragraph.size.width + 1);
    expect(
      needed,
      lessThanOrEqualTo(paragraph.size.height + 0.5),
      reason:
          '"${paragraph.text.toPlainText()}" is cut off: needs '
          '${needed.toStringAsFixed(1)}px, has '
          '${paragraph.size.height.toStringAsFixed(1)}px',
    );
  }
}
