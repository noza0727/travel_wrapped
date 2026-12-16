import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/core/router/app_routes.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';
import 'package:travel_wrapped/presentation/common/app_error_widget.dart';
import 'package:travel_wrapped/presentation/common/app_loading_indicator.dart';
import 'package:travel_wrapped/presentation/common/app_pill.dart';
import 'package:travel_wrapped/presentation/common/app_tab_bar.dart';
import 'package:travel_wrapped/presentation/features/trip_map/bloc/trip_map_cubit.dart';
import 'package:travel_wrapped/presentation/features/trip_map/bloc/trip_map_state.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/journey_palette.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/trip_map_view.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/trips_sheet.dart';

/// The Map tab: every trip drawn on the map, with the "Your trips" sheet.
class TripMapPage extends StatelessWidget {
  const TripMapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.overlayOnLight,
      child: Scaffold(
        body: BlocBuilder<TripMapCubit, TripMapState>(
          builder: (context, state) => switch (state) {
            TripMapInitial() => const SizedBox.shrink(),
            TripMapLoading() => const AppLoadingIndicator(),
            TripMapLoaded() => _MapBody(state: state),
            TripMapError(:final message) => SafeArea(
              child: AppErrorWidget(
                message: message,
                onRetry: () => context.read<TripMapCubit>().load(),
              ),
            ),
          },
        ),
      ),
    );
  }
}

class _MapBody extends StatelessWidget {
  const _MapBody({required this.state});

  final TripMapLoaded state;

  @override
  Widget build(BuildContext context) {
    final insets = MediaQuery.viewPaddingOf(context);
    final tabBarBottom = math.max(AppSizes.tabBarBottom, insets.bottom);
    final height = MediaQuery.sizeOf(context).height;
    final tabStrip =
        tabBarBottom + AppSizes.tabBarHeight + MapSizes.tabStripExtra;
    final palette = JourneyPalette(state.journeys);
    return Stack(
      children: [
        TripMapView(
          journeys: state.journeys,
          outlines: state.outlines,
          visitedCodes: state.visitedCodes,
          palette: palette,
          thumbnails: state.thumbnails,
          placeNames: state.placeNames,
          bottomInset: tabStrip + (height - tabStrip) * MapSizes.sheetStart,
          onPinsVisible: (visible) => context.read<TripMapCubit>()
            ..loadThumbnails(visible.photoIds)
            ..loadPlaceNames(visible.places),
        ),
        Positioned(
          top: insets.top + MapSizes.pillTop,
          left: MapSizes.pillSide,
          right: MapSizes.pillSide,
          // Sits on the map, so it grows with text like the map's names.
          child: MediaQuery.withClampedTextScaling(
            maxScaleFactor: MapSizes.mapTextMaxScale,
            child: Align(
              alignment: Alignment.centerLeft,
              child: AppPill(
                label: AppStrings.mapSummary(
                  state.visitedCodes.length,
                  state.placeCount,
                ),
              ),
            ),
          ),
        ),
        Positioned.fill(
          bottom: tabStrip,
          child: TripsSheet(
            journeys: state.sorted,
            totalKm: state.totalKm,
            sort: state.sort,
            palette: palette,
            bottomPadding: AppSizes.xl,
            onSort: (sort) => context.read<TripMapCubit>().sortBy(sort),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: tabStrip,
          child: const ColoredBox(color: AppColors.surface),
        ),
        Positioned(
          left: AppSizes.xl,
          right: AppSizes.xl,
          bottom: tabBarBottom,
          child: AppTabBar(
            current: AppTab.map,
            onSelect: (tab) {
              if (tab == AppTab.trips) context.go(AppRoutes.home);
            },
          ),
        ),
      ],
    );
  }
}
