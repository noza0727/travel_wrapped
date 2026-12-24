import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/router/app_routes.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';
import 'package:travel_wrapped/presentation/common/app_error_widget.dart';
import 'package:travel_wrapped/presentation/common/app_loading_indicator.dart';
import 'package:travel_wrapped/presentation/common/localized_names.dart';
import 'package:travel_wrapped/presentation/features/country_story/bloc/country_story_cubit.dart';
import 'package:travel_wrapped/presentation/features/country_story/bloc/country_story_state.dart';
import 'package:travel_wrapped/presentation/features/country_story/widgets/story_player.dart';

/// Full-screen photo story of one country, opened from a Home card.
class CountryStoryPage extends StatelessWidget {
  const CountryStoryPage({super.key, required this.code});

  /// ISO code of the country whose story is shown.
  final String code;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.overlayOnDark,
      child: Scaffold(
        // See-through so Home shows while the story is pulled down; the
        // player and the other states paint their own black.
        backgroundColor: AppColors.scrimClear,
        body: BlocConsumer<CountryStoryCubit, CountryStoryState>(
          listenWhen: (_, current) => current is CountryStoryFinished,
          listener: (context, _) => _close(context),
          builder: (context, state) => state.when(
            initial: () => const _Backdrop(),
            loading: () => const _Backdrop(child: AppLoadingIndicator()),
            playing: (story, index, _, _, _) => StoryPlayer(
              story: story,
              index: index,
              image: (state as CountryStoryPlaying).currentImage,
              ready: state.currentReady,
              onClose: () => _close(context),
              onEdit: () => _edit(context),
            ),
            finished: () => const _Backdrop(),
            error: (failure) => _Backdrop(
              child: SafeArea(
                child: AppErrorWidget(
                  message: failure.text(context.l10n),
                  onRetry: () => context.read<CountryStoryCubit>().load(code),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Opens the editor, then restarts the story with the changes.
  Future<void> _edit(BuildContext context) async {
    final cubit = context.read<CountryStoryCubit>();
    await context.push(AppRoutes.editStoryPath(code));
    if (!cubit.isClosed) await cubit.load(code);
  }

  static void _close(BuildContext context) {
    if (context.canPop()) context.pop();
  }
}

/// Black full-screen background for the states without a photo.
class _Backdrop extends StatelessWidget {
  const _Backdrop({this.child});

  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.storyBackground,
      child: SizedBox.expand(child: child),
    );
  }
}
