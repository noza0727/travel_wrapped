import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_icons.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';
import 'package:travel_wrapped/presentation/common/app_error_widget.dart';
import 'package:travel_wrapped/presentation/common/app_loading_indicator.dart';
import 'package:travel_wrapped/presentation/features/pick_home/bloc/pick_home_cubit.dart';
import 'package:travel_wrapped/presentation/features/pick_home/bloc/pick_home_state.dart';
import 'package:travel_wrapped/presentation/features/pick_home/widgets/pick_home_map.dart';
import 'package:travel_wrapped/presentation/features/pick_home/widgets/pick_home_panel.dart';

/// "Pick on map": one tap on an offline map sets home. Pops `true` once
/// saved, so Your countries can refresh.
class PickHomePage extends StatelessWidget {
  const PickHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.overlayOnLight,
      child: Scaffold(
        backgroundColor: AppColors.mapWater,
        body: BlocConsumer<PickHomeCubit, PickHomeState>(
          listener: (context, state) {
            switch (state) {
              case PickHomeSaved():
                context.pop(true);
              case PickHomeReady(:final notice?):
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(SnackBar(content: Text(notice)));
              case _:
                break;
            }
          },
          builder: (context, state) => Stack(
            fit: StackFit.expand,
            children: [
              _buildBody(context, state),
              const Positioned(
                top: 0,
                left: 0,
                child: SafeArea(
                  child: Padding(
                    padding: EdgeInsets.all(AppSizes.lg),
                    child: _BackButton(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, PickHomeState state) =>
      switch (state) {
        PickHomeInitial() || PickHomeSaved() => const SizedBox.shrink(),
        PickHomeLoading() => const AppLoadingIndicator(),
        PickHomeError(:final message) => AppErrorWidget(
          message: message,
          onRetry: () => context.read<PickHomeCubit>().load(),
        ),
        final PickHomeReady ready => Column(
          children: [
            Expanded(
              child: PickHomeMap(
                outlines: ready.outlines,
                start: ready.start,
                picked: ready.picked,
                onPick: (p) => context.read<PickHomeCubit>().pick(p),
              ),
            ),
            PickHomePanel(
              country: ready.pickedCountry,
              onWater: ready.onWater,
              saving: ready.saving,
              onSave: () => context.read<PickHomeCubit>().save(),
            ),
          ],
        ),
      };
}

class _BackButton extends StatelessWidget {
  const _BackButton();

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: AppStrings.back,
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
