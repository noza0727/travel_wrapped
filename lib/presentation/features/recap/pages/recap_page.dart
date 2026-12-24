import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/recap_strings.dart';
import 'package:travel_wrapped/presentation/common/app_empty_state.dart';
import 'package:travel_wrapped/presentation/common/app_error_widget.dart';
import 'package:travel_wrapped/presentation/common/app_loading_indicator.dart';
import 'package:travel_wrapped/presentation/common/app_text_button.dart';
import 'package:travel_wrapped/presentation/features/recap/bloc/recap_cubit.dart';
import 'package:travel_wrapped/presentation/features/recap/bloc/recap_state.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_player.dart';

/// Full-screen "Wrapped" recap of all trips, opened from Home.
class RecapPage extends StatelessWidget {
  const RecapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // See-through so Home shows while the recap is pulled down.
      backgroundColor: AppColors.scrimClear,
      body: BlocBuilder<RecapCubit, RecapState>(
        builder: (context, state) => state.when(
          initial: () => const _Backdrop(color: AppColors.blue),
          loading: () => const _Backdrop(
            color: AppColors.blue,
            child: AppLoadingIndicator(color: AppColors.textOnPhoto),
          ),
          loaded: (recap, slide, photos, outlines, countryLabels) =>
              recap.isEmpty
              ? _Backdrop(child: _Empty(onClose: () => _close(context)))
              : RecapPlayer(
                  recap: recap,
                  slide: slide,
                  photos: photos,
                  outlines: outlines,
                  countryLabels: countryLabels,
                  onClose: () => _close(context),
                  onShare: () => _share(context),
                ),
          error: (message) => _Backdrop(
            child: SafeArea(
              child: AppErrorWidget(
                message: message,
                onRetry: () => context.read<RecapCubit>().load(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Sharing needs a package that isn't added yet, so say it's coming.
  static void _share(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text(RecapStrings.shareSoon)));
  }

  static void _close(BuildContext context) {
    if (context.canPop()) context.pop();
  }
}

/// Full-screen color for the states without slides.
class _Backdrop extends StatelessWidget {
  const _Backdrop({this.color = AppColors.background, this.child});

  final Color color;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: color,
      child: SizedBox.expand(child: child),
    );
  }
}

/// No trips away from home yet.
class _Empty extends StatelessWidget {
  const _Empty({required this.onClose});

  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          const Expanded(child: AppEmptyState(message: RecapStrings.empty)),
          Padding(
            padding: const EdgeInsets.all(AppSizes.lg),
            child: AppTextButton(label: RecapStrings.back, onPressed: onClose),
          ),
        ],
      ),
    );
  }
}
