import 'package:material_ui/material_ui.dart';

import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';

/// Light-blue reassurance chip: "🔒 Your photos stay on your phone."
class PrivacyNote extends StatelessWidget {
  const PrivacyNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSizes.privacyNotePaddingH,
          vertical: AppSizes.md,
        ),
        decoration: BoxDecoration(
          color: AppColors.blueTint,
          borderRadius: BorderRadius.circular(AppSizes.radiusFull),
        ),
        child: Text(
          context.l10n.privacyNote,
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: AppColors.blueDeep),
        ),
      ),
    );
  }
}
