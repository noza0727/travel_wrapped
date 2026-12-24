import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/router/app_routes.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';
import 'package:travel_wrapped/presentation/common/app_primary_button.dart';
import 'package:travel_wrapped/presentation/common/app_text_button.dart';
import 'package:travel_wrapped/presentation/common/localized_names.dart';
import 'package:travel_wrapped/presentation/features/permission/bloc/permission_cubit.dart';
import 'package:travel_wrapped/presentation/features/permission/bloc/permission_state.dart';
import 'package:travel_wrapped/presentation/features/permission/widgets/permission_collage.dart';
import 'package:travel_wrapped/presentation/features/permission/widgets/privacy_note.dart';

/// Explains what we read from photos, then asks for photo access.
class PermissionPage extends StatelessWidget {
  const PermissionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.overlayOnLight,
      child: Scaffold(
        body: SafeArea(
          child: BlocConsumer<PermissionCubit, PermissionState>(
            listener: _onStateChanged,
            builder: (context, state) => _PermissionBody(
              busy: state.when(
                initial: () => false,
                requesting: () => true,
                granted: () => true,
                denied: () => false,
                error: (_) => false,
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _onStateChanged(BuildContext context, PermissionState state) {
    state.whenOrNull(
      granted: () => context.go(AppRoutes.loading),
      denied: () => _showSnackBar(
        context,
        context.l10n.permissionDenied,
        action: SnackBarAction(
          label: context.l10n.openSettings,
          onPressed: context.read<PermissionCubit>().openSettings,
        ),
      ),
      error: (failure) => _showSnackBar(context, failure.text(context.l10n)),
    );
  }

  void _showSnackBar(
    BuildContext context,
    String message, {
    SnackBarAction? action,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message), action: action));
  }
}

class _PermissionBody extends StatelessWidget {
  const _PermissionBody({required this.busy});

  final bool busy;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(child: _buildExplanation(context)),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSizes.screenGutter,
          ),
          child: Column(
            children: [
              AppPrimaryButton(
                label: context.l10n.permissionCta,
                onPressed: busy
                    ? null
                    : context.read<PermissionCubit>().requestAccess,
              ),
              const SizedBox(height: AppSizes.md),
              AppTextButton(
                label: context.l10n.notNow,
                onPressed: () => _goBack(context),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSizes.sm),
      ],
    );
  }

  Widget _buildExplanation(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: AppSizes.welcomeCanvasTop),
        const Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.topCenter,
            child: PermissionCollage(),
          ),
        ),
        const SizedBox(height: AppSizes.xxl),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSizes.huge),
          child: Text(
            context.l10n.permissionTitle,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
        const SizedBox(height: AppSizes.xl),
        const PrivacyNote(),
      ],
    );
  }

  void _goBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.welcome);
    }
  }
}
