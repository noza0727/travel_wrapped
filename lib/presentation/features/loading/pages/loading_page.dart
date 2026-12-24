import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/router/app_routes.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';
import 'package:travel_wrapped/presentation/common/app_empty_state.dart';
import 'package:travel_wrapped/presentation/common/app_error_widget.dart';
import 'package:travel_wrapped/presentation/common/app_primary_button.dart';
import 'package:travel_wrapped/presentation/common/decor_circle.dart';
import 'package:travel_wrapped/presentation/common/localized_names.dart';
import 'package:travel_wrapped/presentation/features/loading/bloc/loading_cubit.dart';
import 'package:travel_wrapped/presentation/features/loading/bloc/loading_state.dart';
import 'package:travel_wrapped/presentation/features/loading/widgets/found_country_chips.dart';
import 'package:travel_wrapped/presentation/features/loading/widgets/loading_photo_stack.dart';

/// Scans the photo library and shows each country as it is found.
class LoadingPage extends StatelessWidget {
  const LoadingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.overlayOnLight,
      child: Scaffold(
        body: Stack(
          children: [
            Positioned(
              top: AppSizes.loadingGlowTop,
              left: (width - AppSizes.loadingGlowSize) / 2,
              child: const DecorCircle(
                size: AppSizes.loadingGlowSize,
                color: AppColors.sunSoft,
              ),
            ),
            SafeArea(
              child: BlocBuilder<LoadingCubit, LoadingState>(
                builder: (context, state) => state.when(
                  initial: () => const SizedBox.shrink(),
                  scanning: (count, found) => _LoadingBody(
                    photoCount: count,
                    found: found,
                    done: false,
                  ),
                  done: (count, found) =>
                      _LoadingBody(photoCount: count, found: found, done: true),
                  empty: () =>
                      AppEmptyState(message: context.l10n.loadingEmpty),
                  error: (failure) => AppErrorWidget(
                    message: failure.text(context.l10n),
                    onRetry: context.read<LoadingCubit>().start,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LoadingBody extends StatelessWidget {
  const _LoadingBody({
    required this.photoCount,
    required this.found,
    required this.done,
  });

  final int photoCount;
  final List<FoundCountry> found;
  final bool done;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: AppSizes.welcomeCanvasTop),
        Flexible(
          flex: AppSizes.loadingStackFlex,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.topCenter,
            child: LoadingPhotoStack(
              spotlight: found.isEmpty ? null : found.last.thumbnail,
              done: done,
            ),
          ),
        ),
        const SizedBox(height: AppSizes.xl),
        Text(
          done ? context.l10n.loadingDoneTitle : context.l10n.loadingTitle,
          textAlign: TextAlign.center,
          style: textTheme.headlineLarge,
        ),
        const SizedBox(height: AppSizes.xs),
        Text(
          '📸 ${context.l10n.photos(photoCount)}',
          textAlign: TextAlign.center,
          style: textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
        ),
        const SizedBox(height: AppSizes.xxl),
        // Takes the rest of the height and scrolls when chips don't fit.
        Expanded(
          flex: AppSizes.loadingChipsFlex,
          child: FoundCountryChips(found: found),
        ),
        _buildCta(context),
      ],
    );
  }

  Widget _buildCta(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.screenGutter,
        0,
        AppSizes.screenGutter,
        AppSizes.lg,
      ),
      child: AnimatedOpacity(
        opacity: done ? 1 : 0,
        duration: const Duration(milliseconds: AppSizes.popInDurationMs),
        child: IgnorePointer(
          ignoring: !done,
          child: AppPrimaryButton(
            label: context.l10n.seeMyTrips,
            onPressed: () => context.go(AppRoutes.yourCountries),
          ),
        ),
      ),
    );
  }
}
