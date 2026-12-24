import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/l10n/app_localizations.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';

/// The app's main sections, shown in [AppTabBar].
enum AppTab {
  trips(AppStrings.tabTripsEmoji),
  map(AppStrings.tabMapEmoji),
  days(AppStrings.tabDaysEmoji);

  const AppTab(this.emoji);

  final String emoji;

  /// The tab's name in the app's language.
  String label(AppLocalizations l10n) => switch (this) {
    trips => l10n.tabTrips,
    map => l10n.tabMap,
    days => l10n.tabDays,
  };
}

/// Floating white pill with one emoji tab per [AppTab].
class AppTabBar extends StatelessWidget {
  const AppTabBar({super.key, required this.current, this.onSelect});

  final AppTab current;

  /// Called with the tapped tab; `null` disables switching.
  final ValueChanged<AppTab>? onSelect;

  @override
  Widget build(BuildContext context) {
    // Fixed-height bar: cap text growth like the system tab bars do.
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: AppSizes.tabBarMaxTextScale,
      child: _buildBar(),
    );
  }

  Widget _buildBar() {
    return Container(
      height: AppSizes.tabBarHeight,
      padding: const EdgeInsets.all(AppSizes.tabBarPadding),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusFull),
        boxShadow: AppShadows.tabBar,
      ),
      child: Row(
        children: [
          for (final tab in AppTab.values) ...[
            if (tab != AppTab.values.first)
              const SizedBox(width: AppSizes.tabBarGap),
            Expanded(
              child: _TabButton(
                tab: tab,
                selected: tab == current,
                onTap: onSelect == null ? null : () => onSelect!(tab),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({required this.tab, required this.selected, this.onTap});

  final AppTab tab;
  final bool selected;
  final VoidCallback? onTap;

  /// Luminance weights (Rec. 709) for desaturating unselected emoji.
  static const _r = 0.2126;
  static const _g = 0.7152;
  static const _b = 0.0722;

  static List<double> _saturation(double s) {
    final i = 1 - s;
    return [
      _r * i + s, _g * i, _b * i, 0, 0, //
      _r * i, _g * i + s, _b * i, 0, 0,
      _r * i, _g * i, _b * i + s, 0, 0,
      0, 0, 0, 1, 0,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final emoji = Text(
      tab.emoji,
      style: textTheme.titleLarge?.copyWith(
        fontSize: AppSizes.tabEmoji,
        height: 1,
      ),
    );
    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: AppSizes.tabSwitchMs),
          decoration: BoxDecoration(
            color: selected ? AppColors.tabSelected : AppColors.scrimClear,
            borderRadius: BorderRadius.circular(AppSizes.tabRadius),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (selected)
                emoji
              else
                Opacity(
                  opacity: AppSizes.tabInactiveOpacity,
                  child: ColorFiltered(
                    colorFilter: ColorFilter.matrix(
                      _saturation(AppSizes.tabInactiveSaturation),
                    ),
                    child: emoji,
                  ),
                ),
              Text(
                tab.label(context.l10n),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.labelSmall?.copyWith(
                  color: selected
                      ? AppColors.textPrimary
                      : AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
