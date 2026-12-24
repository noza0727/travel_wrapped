import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';
import 'package:travel_wrapped/presentation/features/trip_map/bloc/trip_map_state.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/journey_palette.dart';
import 'package:travel_wrapped/presentation/features/trip_map/widgets/map_sheet.dart';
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
    required this.onSelect,
    this.collapse,
  });

  /// Journeys in display order.
  final List<Journey> journeys;
  final double totalKm;
  final JourneySort sort;
  final JourneyPalette palette;

  /// Room left under the list for the floating tab bar.
  final double bottomPadding;

  /// Lets the page shrink the sheet; see [MapSheet.collapse].
  final SheetCollapse? collapse;
  final ValueChanged<JourneySort> onSort;

  /// Called with a journey's ID when its row is tapped.
  final ValueChanged<String> onSelect;

  /// The total is rounded to the nearest 100 km.
  static const _kmStep = 100;

  @override
  Widget build(BuildContext context) {
    return MapSheet(
      collapse: collapse,
      header: _buildHeader(context),
      bottomPadding: bottomPadding,
      rows: [
        for (final journey in journeys)
          TripRow(
            key: ValueKey(journey.id),
            journey: journey,
            colors: palette.of(journey),
            onTap: () => onSelect(journey.id),
          ),
      ],
    );
  }

  List<Widget> _buildHeader(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final quiet = textTheme.bodySmall?.copyWith(color: AppColors.textTertiary);
    final km = (totalKm / _kmStep).round() * _kmStep;
    final first = palette.firstYear, last = palette.lastYear;
    return [
      Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.end,
        children: [
          Text(context.l10n.yourTrips, style: textTheme.headlineSmall),
          if (journeys.isNotEmpty) Text(context.l10n.km(km), style: quiet),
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
        Text(context.l10n.mapNoTrips, style: quiet)
      else
        SortChips(current: sort, onPick: onSort),
    ];
  }
}
