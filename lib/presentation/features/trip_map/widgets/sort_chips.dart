import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/presentation/features/trip_map/bloc/trip_map_state.dart';

/// Newest / Oldest / Longest / Most places chips; wraps on narrow screens.
class SortChips extends StatelessWidget {
  const SortChips({super.key, required this.current, required this.onPick});

  final JourneySort current;
  final ValueChanged<JourneySort> onPick;

  static String _label(JourneySort sort) => switch (sort) {
    JourneySort.newest => AppStrings.sortNewest,
    JourneySort.oldest => AppStrings.sortOldest,
    JourneySort.longest => AppStrings.sortLongest,
    JourneySort.mostPlaces => AppStrings.sortMostPlaces,
  };

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelMedium;
    return Semantics(
      label: AppStrings.sortTrips,
      container: true,
      child: Wrap(
        spacing: MapSizes.chipGap,
        runSpacing: MapSizes.chipGap,
        children: [
          for (final sort in JourneySort.values)
            Semantics(
              button: true,
              selected: sort == current,
              child: GestureDetector(
                onTap: () => onPick(sort),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: MapSizes.chipPaddingH,
                    vertical: MapSizes.chipPaddingV,
                  ),
                  decoration: BoxDecoration(
                    color: sort == current
                        ? AppColors.tabSelected
                        : AppColors.surface,
                    borderRadius: BorderRadius.circular(AppSizes.radiusFull),
                    border: Border.all(
                      color: sort == current
                          ? AppColors.textPrimary
                          : AppColors.border,
                      width: MapSizes.chipBorder,
                    ),
                  ),
                  child: Text(_label(sort), style: style),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
