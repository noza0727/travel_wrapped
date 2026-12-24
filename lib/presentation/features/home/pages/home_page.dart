import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/router/app_routes.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';
import 'package:travel_wrapped/domain/entities/country_visit.dart';
import 'package:travel_wrapped/presentation/common/app_empty_state.dart';
import 'package:travel_wrapped/presentation/common/app_error_widget.dart';
import 'package:travel_wrapped/presentation/common/app_loading_indicator.dart';
import 'package:travel_wrapped/presentation/common/app_primary_button.dart';
import 'package:travel_wrapped/presentation/common/app_secondary_button.dart';
import 'package:travel_wrapped/presentation/common/app_tab_bar.dart';
import 'package:travel_wrapped/presentation/features/home/bloc/home_cubit.dart';
import 'package:travel_wrapped/presentation/features/home/bloc/home_state.dart';
import 'package:travel_wrapped/presentation/features/home/widgets/country_trip_card.dart';

/// Home: one big photo card per country, a recap button and the tab bar.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.overlayOnLight,
      child: Scaffold(
        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) => state.when(
            initial: () => const SizedBox.shrink(),
            loading: () => const AppLoadingIndicator(),
            loaded: (trips, covers) => trips.isEmpty
                ? const _NoTrips()
                : _TripsBody(trips: trips, covers: covers),
            error: (message) => SafeArea(
              child: AppErrorWidget(
                message: message,
                onRetry: () => context.read<HomeCubit>().load(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TripsBody extends StatelessWidget {
  const _TripsBody({required this.trips, required this.covers});

  final List<CountryVisit> trips;
  final Map<String, Uint8List> covers;

  @override
  Widget build(BuildContext context) {
    final insets = MediaQuery.viewPaddingOf(context);
    final tabBarBottom = math.max(AppSizes.tabBarBottom, insets.bottom);
    return Stack(
      children: [
        ListView(
          padding: EdgeInsets.fromLTRB(
            AppSizes.xl,
            insets.top + AppSizes.homeTopPadding,
            AppSizes.xl,
            AppSizes.homeListBottom + insets.bottom,
          ),
          children: [..._buildHeader(context), ..._buildCards(context)],
        ),
        Positioned(
          left: AppSizes.xl,
          right: AppSizes.xl,
          bottom:
              tabBarBottom - AppSizes.tabBarBottom + AppSizes.recapButtonBottom,
          child: AppPrimaryButton(
            label: AppStrings.watchRecap,
            onPressed: () => context.push(AppRoutes.recap),
          ),
        ),
        Positioned(
          left: AppSizes.xl,
          right: AppSizes.xl,
          bottom: tabBarBottom,
          child: AppTabBar(
            current: AppTab.trips,
            onSelect: (tab) {
              if (tab == AppTab.map) context.go(AppRoutes.map);
            },
          ),
        ),
      ],
    );
  }

  List<Widget> _buildHeader(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return [
      Text(
        AppStrings.homeGreeting,
        style: textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary),
      ),
      const SizedBox(height: AppSizes.homeTitleTop),
      Text(AppStrings.homeTitle(trips.length), style: textTheme.displaySmall),
      const SizedBox(height: AppSizes.xl),
    ];
  }

  List<Widget> _buildCards(BuildContext context) => [
    for (final (i, trip) in trips.indexed) ...[
      if (i > 0) const SizedBox(height: AppSizes.tripCardGap),
      CountryTripCard(
        key: ValueKey(trip.country.code),
        trip: trip,
        cover: covers[trip.coverPhotoId],
        onTap: () =>
            _open(context, AppRoutes.countryStoryPath(trip.country.code)),
        onLongPress: () =>
            _open(context, AppRoutes.editStoryPath(trip.country.code)),
      ),
    ],
  ];
}

/// Opens [path] on top of Home, then refreshes in case a cover changed.
Future<void> _open(BuildContext context, String path) async {
  final cubit = context.read<HomeCubit>();
  await context.push(path);
  if (!cubit.isClosed) await cubit.refresh();
}

/// Shown when every country is hidden: send the user back to pick some.
class _NoTrips extends StatelessWidget {
  const _NoTrips();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const Expanded(child: AppEmptyState(message: AppStrings.homeEmpty)),
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSizes.screenGutter,
              0,
              AppSizes.screenGutter,
              AppSizes.lg,
            ),
            child: AppSecondaryButton(
              label: AppStrings.chooseCountries,
              onPressed: () => context.go(AppRoutes.yourCountries),
            ),
          ),
        ],
      ),
    );
  }
}
