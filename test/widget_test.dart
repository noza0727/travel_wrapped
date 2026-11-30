import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/main.dart';

void main() {
  testWidgets('Welcome screen shows headline and Choose photos button',
      (tester) async {
    await tester.pumpWidget(const TravelWrappedApp());
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.welcomeTitle), findsOneWidget);
    expect(find.text(AppStrings.welcomeCta), findsOneWidget);
  });
}
