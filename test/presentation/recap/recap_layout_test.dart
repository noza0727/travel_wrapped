import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/presentation/features/recap/bloc/recap_state.dart';
import 'package:travel_wrapped/presentation/features/recap/pages/recap_page.dart';

import '../../helpers/layout_harness.dart';
import '../../helpers/recap_fixtures.dart';

/// Every slide with worst-case content, on every phone and text size.
void main() {
  setUpAll(loadAppFonts);

  final cases = {
    for (final slide in bigRecap.slides) slide.name: (bigRecap, slide),
    'empty': (TravelRecap.empty, RecapSlide.days),
  };

  for (final phone in phones) {
    for (final scale in textScales) {
      group('${phone.name}, text ×$scale', () {
        for (final MapEntry(key: name, value: (recap, slide))
            in cases.entries) {
          testWidgets('Recap – $name fits without overflow', (tester) async {
            await pumpPage(
              tester,
              BlocProvider(
                create: (_) => recapCubit(recap, slide: slide),
                child: const RecapPage(),
              ),
              phone: phone,
              textScale: scale,
            );

            expect(tester.takeException(), isNull);
            expectNoClippedText(tester);
          });
        }
      });
    }
  }
}
