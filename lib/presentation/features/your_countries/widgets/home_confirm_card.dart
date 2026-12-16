import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/home_area.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';
import 'package:travel_wrapped/presentation/common/app_primary_button.dart';
import 'package:travel_wrapped/presentation/common/app_secondary_button.dart';
import 'package:travel_wrapped/presentation/common/app_text_button.dart';
import 'package:travel_wrapped/presentation/features/your_countries/widgets/home_area_map.dart';

/// Top card of Your countries: "Is this your home?" with the cover photo,
/// a small map with a dot, and the user's answer.
class HomeConfirmCard extends StatefulWidget {
  const HomeConfirmCard({
    super.key,
    required this.home,
    required this.preferences,
    required this.outlines,
    required this.thumbnail,
    required this.busy,
    required this.onConfirm,
    required this.onPickOnMap,
    required this.onNoHome,
  });

  final HomeArea? home;
  final TripPreferences preferences;
  final List<CountryOutline> outlines;
  final Uint8List? thumbnail;

  /// Whether an answer is being saved; buttons are off meanwhile.
  final bool busy;
  final VoidCallback onConfirm;
  final VoidCallback onPickOnMap;
  final VoidCallback onNoHome;

  @override
  State<HomeConfirmCard> createState() => _HomeConfirmCardState();
}

class _HomeConfirmCardState extends State<HomeConfirmCard> {
  /// Showing "Pick on map / I don't live in these photos" after
  /// "Not my home" or "Change". Purely local UI state.
  bool _showOptions = false;

  @override
  void didUpdateWidget(HomeConfirmCard old) {
    super.didUpdateWidget(old);
    if (old.preferences != widget.preferences) _showOptions = false;
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final home = widget.home;
    return Container(
      padding: const EdgeInsets.all(AppSizes.homeCardPadding),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
        boxShadow: AppShadows.chip,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(_title, style: textTheme.titleLarge),
          const SizedBox(height: AppSizes.md),
          if (home != null && !_showOptions) ...[
            _buildMedia(home),
            const SizedBox(height: AppSizes.md),
            Text(
              AppStrings.homeMeta(
                home.country.flag,
                home.country.name,
                home.photoCount,
              ),
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ] else
            Text(
              _body,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          const SizedBox(height: AppSizes.lg),
          ..._buildActions(),
          const SizedBox(height: AppSizes.sm),
          Text(
            AppStrings.homePrivacy,
            textAlign: TextAlign.center,
            style: textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  bool get _confirmed => widget.preferences.confirmedHome != null;

  String get _title => switch ((widget.home, _showOptions)) {
    (_, true) => AppStrings.homeNo,
    (_?, false) when _confirmed => AppStrings.homeConfirmedTitle,
    (_?, false) => AppStrings.homeQuestion,
    (null, false) when widget.preferences.homeRejected =>
      AppStrings.homeNoneTitle,
    (null, false) => AppStrings.homeNotFoundTitle,
  };

  String get _body => switch ((_showOptions, widget.preferences.homeRejected)) {
    (true, _) => AppStrings.homeOptionsBody,
    (false, true) => AppStrings.homeNoneBody,
    (false, false) => AppStrings.homeNotFoundBody,
  };

  Widget _buildMedia(HomeArea home) {
    final bytes = widget.thumbnail;
    return SizedBox(
      height: AppSizes.homeCardMediaHeight,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (home.coverPhotoId != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(AppSizes.radiusSm),
              child: Container(
                width: AppSizes.homeCardPhoto,
                color: AppColors.photoPlaceholder,
                child: bytes == null
                    ? null
                    : Image.memory(
                        bytes,
                        fit: BoxFit.cover,
                        gaplessPlayback: true,
                        errorBuilder: (_, _, _) => const SizedBox.shrink(),
                      ),
              ),
            ),
            const SizedBox(width: AppSizes.md),
          ],
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppSizes.radiusSm),
              child: HomeAreaMap(home: home, outlines: widget.outlines),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildActions() {
    final busy = widget.busy;
    void Function()? when(VoidCallback f) => busy ? null : f;
    final hasHome = widget.home != null;
    if (_showOptions || (!hasHome && !widget.preferences.homeDecided)) {
      return [
        AppSecondaryButton(
          label: AppStrings.homePickOnMap,
          onPressed: when(widget.onPickOnMap),
        ),
        AppTextButton(
          label: _showOptions ? AppStrings.homeNoneOption : AppStrings.homeSkip,
          onPressed: when(widget.onNoHome),
        ),
        if (_showOptions && hasHome)
          AppTextButton(
            label: AppStrings.back,
            onPressed: when(() => setState(() => _showOptions = false)),
          ),
      ];
    }
    if (!hasHome) {
      return [
        AppSecondaryButton(
          label: AppStrings.homePickOnMap,
          onPressed: when(widget.onPickOnMap),
        ),
      ];
    }
    if (_confirmed) {
      return [
        AppTextButton(
          label: AppStrings.homeChange,
          onPressed: when(() => setState(() => _showOptions = true)),
        ),
      ];
    }
    return [
      AppPrimaryButton(
        label: AppStrings.homeYes,
        onPressed: when(widget.onConfirm),
      ),
      const SizedBox(height: AppSizes.md),
      AppSecondaryButton(
        label: AppStrings.homeNo,
        onPressed: when(() => setState(() => _showOptions = true)),
      ),
    ];
  }
}
