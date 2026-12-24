import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/router/app_routes.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';
import 'package:travel_wrapped/presentation/common/app_primary_button.dart';
import 'package:travel_wrapped/presentation/common/decor_circle.dart';
import 'package:travel_wrapped/presentation/features/welcome/widgets/welcome_collage.dart';

/// First screen: photo collage, headline and the "Choose photos" button.
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.overlayOnLight,
      child: Scaffold(
        body: Stack(
          children: [
            const Positioned(
              top: AppSizes.welcomeSunTop,
              right: AppSizes.welcomeSunRight,
              child: DecorCircle(
                size: AppSizes.welcomeSunSize,
                color: AppColors.sun,
              ),
            ),
            const Positioned(
              bottom: AppSizes.welcomeBlobBottom,
              left: AppSizes.welcomeBlobLeft,
              child: DecorCircle(
                size: AppSizes.welcomeBlobSize,
                color: AppColors.blueSoft,
              ),
            ),
            SafeArea(child: _buildContent(context)),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSizes.welcomeCanvasTop),
        const Expanded(
          child: Align(
            alignment: Alignment.topCenter,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.topCenter,
              child: WelcomeCollage(),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.titleGutter),
          child: Text(
            context.l10n.welcomeTitle,
            style: Theme.of(context).textTheme.displayMedium,
          ),
        ),
        const SizedBox(height: AppSizes.xxxl),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.screenGutter,
          ),
          child: AppPrimaryButton(
            label: context.l10n.welcomeCta,
            onPressed: () => context.push(AppRoutes.permission),
          ),
        ),
        const SizedBox(height: AppSizes.lg),
      ],
    );
  }
}
