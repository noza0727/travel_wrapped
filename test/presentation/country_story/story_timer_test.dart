import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/presentation/features/country_story/bloc/country_story_cubit.dart';
import 'package:travel_wrapped/presentation/features/country_story/bloc/country_story_state.dart';
import 'package:travel_wrapped/presentation/features/country_story/pages/country_story_page.dart';

import '../../helpers/layout_harness.dart';
import '../../fakes/fake_repositories.dart';
import '../../helpers/story_fixtures.dart';

void main() {
  testWidgets('the timer waits while the photo downloads', (tester) async {
    final photos = SlowPhotos();
    final cubit = storyCubit(source: photos);
    await pumpPage(
      tester,
      BlocProvider<CountryStoryCubit>(
        create: (_) => cubit..load('ID'),
        child: const CountryStoryPage(code: 'ID'),
      ),
      phone: phones.last,
      textScale: 1,
    );

    // Far longer than one photo's time: still on the first, still waiting.
    await tester.pump(const Duration(milliseconds: AppSizes.storyMomentMs * 2));
    expect((cubit.state as CountryStoryPlaying).index, 0);

    photos.arrive('p0');
    await tester.pump();
    await tester.pump(
      const Duration(milliseconds: AppSizes.storyMomentMs + 100),
    );
    expect((cubit.state as CountryStoryPlaying).index, 1);
  });
}
