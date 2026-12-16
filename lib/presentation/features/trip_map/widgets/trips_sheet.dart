import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/presentation/features/trip_map/bloc/trip_map_state.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/journey_palette.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/sort_chips.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/trip_row.dart';

/// The draggable "Your trips" sheet: total km, the time ramp with its first
/// and last year, sort chips and the trip list.
class TripsSheet extends StatelessWidget {
  const TripsSheet({
    super.key,
    required this.journeys,
    required this.totalKm,
    required this.sort,
    required this.palette,
    required this.bottomPadding,
    required this.onSort,
  });

  /// Journeys in display order.
  final List<Journey> journeys;
  final double totalKm;
  final JourneySort sort;
  final JourneyPalette palette;

  /// Room left under the list for the floating tab bar.
  final double bottomPadding;
  final ValueChanged<JourneySort> onSort;

  /// The total is rounded to the nearest 100 km.
  static const _kmStep = 100;

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: MapSizes.sheetStart,
      minChildSize: MapSizes.sheetMin,
      maxChildSize: MapSizes.sheetMax,
      snap: true,
      snapSizes: const [MapSizes.sheetStart],
      builder: (context, controller) => DecoratedBox(
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(MapSizes.sheetRadius),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.shadowBrown18,
              offset: Offset(0, -AppSizes.shadowSoftY),
              blurRadius: AppSizes.shadowLgBlur,
            ),
          ],
        ),
        child: ListView(
          controller: controller,
          // Rows reach into the side padding; everything else is inset.
          padding: EdgeInsets.fromLTRB(
            MapSizes.sheetPaddingH - MapSizes.rowInset,
            MapSizes.sheetPaddingTop,
            MapSizes.sheetPaddingH - MapSizes.rowInset,
            bottomPadding,
          ),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: MapSizes.rowInset,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: _buildHeader(context),
              ),
            ),
            const SizedBox(height: MapSizes.sheetGap),
            for (final journey in journeys)
              TripRow(
                key: ValueKey(journey.id),
                journey: journey,
                colors: palette.of(journey),
              ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildHeader(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final quiet = textTheme.bodySmall?.copyWith(color: AppColors.textTertiary);
    final km = (totalKm / _kmStep).round() * _kmStep;
    final first = palette.firstYear, last = palette.lastYear;
    return [
      Center(
        child: Container(
          width: AppSizes.sheetHandleWidth,
          height: AppSizes.sheetHandleHeight,
          decoration: BoxDecoration(
            color: AppColors.handle,
            borderRadius: BorderRadius.circular(AppSizes.radiusFull),
          ),
        ),
      ),
      const SizedBox(height: MapSizes.sheetGap),
      Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.end,
        children: [
          Text(AppStrings.yourTrips, style: textTheme.headlineSmall),
          if (journeys.isNotEmpty) Text(AppStrings.km(km), style: quiet),
        ],
      ),
      const SizedBox(height: MapSizes.sheetGap),
      Container(
        height: MapSizes.rampBarHeight,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(MapSizes.rampBarRadius),
          gradient: const LinearGradient(colors: AppColors.journeyRamp),
        ),
      ),
      if (first != null && last != null) ...[
        const SizedBox(height: MapSizes.rampLabelGap),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('$first', style: quiet),
            Text('$last', style: quiet),
          ],
        ),
      ],
      const SizedBox(height: MapSizes.sheetGap),
      if (journeys.isEmpty)
        Text(AppStrings.mapNoTrips, style: quiet)
      else
        SortChips(current: sort, onPick: onSort),
    ];
  }
}
