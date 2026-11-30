import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/router/app_routes.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../common/app_primary_button.dart';
import '../../../common/decor_circle.dart';
import '../widgets/welcome_collage.dart';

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
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.titleGutter,
          ),
          child: Text(
            AppStrings.welcomeTitle,
            style: Theme.of(context).textTheme.displayMedium,
          ),
        ),
        const SizedBox(height: AppSizes.xxxl),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.screenGutter,
          ),
          child: AppPrimaryButton(
            label: AppStrings.welcomeCta,
            onPressed: () => context.push(AppRoutes.permission),
          ),
        ),
        const SizedBox(height: AppSizes.lg),
      ],
    );
  }
}
