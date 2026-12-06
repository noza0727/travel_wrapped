import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/presentation/features/loading/bloc/loading_cubit.dart';
import 'package:travel_wrapped/presentation/features/loading/bloc/loading_state.dart';
import 'package:travel_wrapped/presentation/features/loading/pages/loading_page.dart';
import 'package:travel_wrapped/presentation/features/loading/widgets/found_country_chips.dart';

import '../../helpers/layout_harness.dart';
import '../../helpers/seeded_loading_cubit.dart';

const _countries = [
  Country(code: 'TH', name: 'Thailand'),
  Country(code: 'MY', name: 'Malaysia'),
  Country(code: 'ID', name: 'Indonesia'),
  Country(code: 'VN', name: 'Vietnam'),
  Country(code: 'KH', name: 'Cambodia'),
  Country(code: 'LA', name: 'Laos'),
  Country(code: 'SG', name: 'Singapore'),
  Country(code: 'PH', name: 'Philippines'),
  Country(code: 'JP', name: 'Japan'),
  Country(code: 'KR', name: 'South Korea'),
];

Finder _chip(Country c) => find.text(AppStrings.countryFound(c.flag, c.name));

void main() {
  setUpAll(loadAppFonts);

  for (final phone in phones) {
    testWidgets('${phone.name}: every found country can be scrolled to', (
      tester,
    ) async {
      await pumpPage(
        tester,
        BlocProvider<LoadingCubit>(
          create: (_) => SeededLoadingCubit(
            LoadingState.done(
              photoCount: 5000,
              found: [for (final c in _countries) FoundCountry(country: c)],
            ),
          ),
          child: const LoadingPage(),
        ),
        phone: phone,
        textScale: 1,
      );

      // Starts on the newest find; the first ones are scrolled out of view.
      expect(_chip(_countries.last).hitTestable(), findsOneWidget);
      expect(_chip(_countries.first).hitTestable(), findsNothing);

      await tester.dragUntilVisible(
        _chip(_countries.first),
        find.byType(FoundCountryChips),
        const Offset(0, 100),
      );
      await tester.pump(const Duration(milliseconds: 500));

      expect(_chip(_countries.first).hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }
}
