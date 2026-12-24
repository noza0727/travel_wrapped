import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_icons.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/l10n/l10n_formats.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/core/router/app_routes.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';
import 'package:travel_wrapped/presentation/common/app_error_widget.dart';
import 'package:travel_wrapped/presentation/common/app_loading_indicator.dart';
import 'package:travel_wrapped/presentation/common/app_pill.dart';
import 'package:travel_wrapped/presentation/common/app_tab_bar.dart';
import 'package:travel_wrapped/presentation/common/localized_names.dart';
import 'package:travel_wrapped/presentation/features/trip_map/bloc/trip_map_cubit.dart';
import 'package:travel_wrapped/presentation/features/trip_map/bloc/trip_map_state.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/journey_palette.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/map_round_button.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/map_sheet.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/places_sheet.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/trip_map_view.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/trips_sheet.dart';

/// The Map tab: every trip drawn on the map, with the "Your trips" sheet;
/// one trip in focus shows its places and the "Your places" sheet.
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
            TripMapError(:final failure) => SafeArea(
              child: AppErrorWidget(
                message: failure.text(context.l10n),
                onRetry: () => context.read<TripMapCubit>().load(),
              ),
            ),
          },
        ),
      ),
    );
  }
}

class _MapBody extends StatefulWidget {
  const _MapBody({required this.state});

  final TripMapLoaded state;

  @override
  State<_MapBody> createState() => _MapBodyState();
}

class _MapBodyState extends State<_MapBody> {
  /// Fired by a tap on empty map: the sheet shrinks to show more map.
  final _collapse = SheetCollapse();

  TripMapLoaded get state => widget.state;

  @override
  void dispose() {
    _collapse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final insets = MediaQuery.viewPaddingOf(context);
    final tabBarBottom = math.max(AppSizes.tabBarBottom, insets.bottom);
    final height = MediaQuery.sizeOf(context).height;
    final tabStrip =
        tabBarBottom + AppSizes.tabBarHeight + MapSizes.tabStripExtra;
    final palette = JourneyPalette(state.journeys);
    final cubit = context.read<TripMapCubit>();
    final selected = state.selected;
    return PopScope(
      // Back leaves the trip in focus before it leaves the tab.
      canPop: selected == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) cubit.select(null);
      },
      child: Stack(
        children: [
          TripMapView(
            journeys: state.journeys,
            selected: selected,
            place: state.place,
            outlines: state.outlines,
            details: state.details,
            visitedCodes: state.visitedCodes,
            palette: palette,
            thumbnails: state.thumbnails,
            placeNames: state.placeNames,
            bottomInset: tabStrip + (height - tabStrip) * MapSizes.sheetStart,
            onPinsVisible: (visible) => cubit
              ..loadThumbnails(visible.photoIds)
              ..loadPlaceNames(visible.places),
            onSelect: cubit.select,
            onEmptyTap: _collapse.call,
            onPlace: (place) => cubit.selectPlace(
              place == null ? null : selected?.places.indexOf(place),
            ),
          ),
          Positioned(
            top: insets.top + MapSizes.pillTop,
            left: MapSizes.pillSide,
            right: MapSizes.pillSide,
            child: _TopBar(state: state),
          ),
          Positioned.fill(bottom: tabStrip, child: _buildSheet(cubit, palette)),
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
                // The Map tab, from a trip, goes back to all trips.
                if (tab == AppTab.map) cubit.select(null);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSheet(TripMapCubit cubit, JourneyPalette palette) {
    final selected = state.selected;
    if (selected != null) {
      return PlacesSheet(
        key: ValueKey(selected.id),
        journey: selected,
        placeIndex: state.placeIndex,
        onPlace: cubit.selectPlace,
        onClose: () => cubit.select(null),
        onNeedPhotos: cubit.loadThumbnails,
        onGalleryClosed: cubit.refreshPinPhotos,
        thumbnails: state.thumbnails,
        placeNames: state.placeNames,
        bottomPadding: AppSizes.xl,
        collapse: _collapse,
      );
    }
    return TripsSheet(
      journeys: state.sorted,
      totalKm: state.totalKm,
      sort: state.sort,
      palette: palette,
      bottomPadding: AppSizes.xl,
      onSort: cubit.sortBy,
      onSelect: cubit.select,
      collapse: _collapse,
    );
  }
}

/// The pill over the map: the summary of all trips, or the trip in focus
/// with a round back button before it.
class _TopBar extends StatelessWidget {
  const _TopBar({required this.state});

  final TripMapLoaded state;

  @override
  Widget build(BuildContext context) {
    final selected = state.selected;
    // Sits on the map, so it grows with text like the map's names.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: MapSizes.mapTextMaxScale,
      child: Row(
        children: [
          if (selected != null) ...[
            MapRoundButton(
              icon: AppIcons.back,
              label: context.l10n.allTrips,
              onTap: () => context.read<TripMapCubit>().select(null),
            ),
            const SizedBox(width: MapSizes.backGap),
          ],
          Flexible(
            child: AppPill(
              label: selected == null
                  ? context.l10n.mapSummary(
                      state.visitedCodes.length,
                      state.placeCount,
                    )
                  : context.l10n.tripPill(
                      selected.titleIn(context.l10n),
                      selected.startedAt,
                    ),
              // The sheet shows the full title; the pill stays off the pins.
              maxLines: selected == null ? null : 1,
            ),
          ),
        ],
      ),
    );
  }
}
