import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_icons.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';

/// Round white back button at the top of a pushed screen; goes back.
class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      button: true,
      label: context.l10n.back,
      child: GestureDetector(
        onTap: () => context.pop(),
        child: Container(
          width: AppSizes.flagBadgeMd,
          height: AppSizes.flagBadgeMd,
          decoration: const BoxDecoration(
            color: AppColors.surface,
            shape: BoxShape.circle,
            boxShadow: AppShadows.badge,
          ),
          child: const Icon(
            AppIcons.back,
            size: AppSizes.iconMd,
            color: AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}
