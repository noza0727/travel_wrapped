import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/di/injection.dart';
import 'package:travel_wrapped/main.dart';

void main() {
  setUpAll(configureDependencies);

  testWidgets('Welcome screen shows headline and Choose photos button', (
    tester,
  ) async {
    await tester.pumpWidget(const TravelWrappedApp());
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.welcomeTitle), findsOneWidget);
    expect(find.text(AppStrings.welcomeCta), findsOneWidget);
  });

  testWidgets('Choose photos opens the Permission explanation', (tester) async {
    await tester.pumpWidget(const TravelWrappedApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text(AppStrings.welcomeCta));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.permissionTitle), findsOneWidget);
    expect(find.text(AppStrings.privacyNote), findsOneWidget);
    expect(find.text(AppStrings.permissionCta), findsOneWidget);

    await tester.tap(find.text(AppStrings.notNow));
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.welcomeTitle), findsOneWidget);
  });
}
