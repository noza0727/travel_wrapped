import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';
import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/presentation/common/app_primary_button.dart';
import 'package:travel_wrapped/presentation/common/localized_names.dart';

/// Bottom card on the pick-home map: what was tapped and the save button.
class PickHomePanel extends StatelessWidget {
  const PickHomePanel({
    super.key,
    required this.country,
    required this.onWater,
    required this.saving,
    required this.onSave,
  });

  final Country? country;
  final bool onWater;
  final bool saving;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final country = this.country;
    final message = switch ((country, onWater)) {
      (final Country c, _) => context.l10n.pickHomeAt(
        c.flag,
        c.nameIn(context.l10n),
      ),
      (null, true) => context.l10n.pickHomeOnWater,
      (null, false) => context.l10n.pickHomeHint,
    };
    return Container(
      padding: const EdgeInsets.all(AppSizes.pickHomePanelPadding),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppSizes.radiusLg),
        ),
        boxShadow: AppShadows.chip,
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(context.l10n.pickHomeTitle, style: textTheme.titleLarge),
            const SizedBox(height: AppSizes.xs),
            Text(
              message,
              style: textTheme.bodyMedium?.copyWith(
                color: onWater ? AppColors.coral : AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSizes.lg),
            AppPrimaryButton(
              label: context.l10n.pickHomeSave,
              onPressed: country == null || saving ? null : onSave,
            ),
          ],
        ),
      ),
    );
  }
}
