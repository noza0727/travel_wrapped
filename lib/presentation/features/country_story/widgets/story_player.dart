import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/extensions/l10n_extension.dart';
import 'package:travel_wrapped/core/l10n/l10n_formats.dart';
import 'package:travel_wrapped/domain/entities/story_moment.dart';
import 'package:travel_wrapped/presentation/common/app_loading_indicator.dart';
import 'package:travel_wrapped/presentation/common/app_pill.dart';
import 'package:travel_wrapped/presentation/features/country_story/bloc/country_story_cubit.dart';
import 'package:travel_wrapped/presentation/features/country_story/widgets/story_header.dart';
import 'package:travel_wrapped/presentation/features/country_story/widgets/story_progress_bar.dart';
import 'package:travel_wrapped/presentation/common/swipe_down_to_dismiss.dart';

/// Shows the current story photo and times it once it has loaded;
/// tap left/right to step, hold to pause.
class StoryPlayer extends StatefulWidget {
  const StoryPlayer({
    super.key,
    required this.story,
    required this.index,
    required this.image,
    required this.ready,
    required this.onClose,
    required this.onEdit,
  });

  final CountryStory story;
  final int index;

  /// Bytes of the current photo (sharp or preview), or `null` while none
  /// has loaded.
  final Uint8List? image;

  /// Whether the current photo has finished loading. Its timer only runs
  /// then, so slow iCloud downloads don't play out over a blank screen.
  final bool ready;
  final VoidCallback onClose;

  /// Opens the editor; the story pauses until it returns.
  final Future<void> Function() onEdit;

  @override
  State<StoryPlayer> createState() => _StoryPlayerState();
}

class _StoryPlayerState extends State<StoryPlayer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _timer = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: AppSizes.storyMomentMs),
  )..addStatusListener(_onTimerStatus);

  @override
  void initState() {
    super.initState();
    _play();
  }

  @override
  void didUpdateWidget(StoryPlayer old) {
    super.didUpdateWidget(old);
    if (old.index != widget.index) {
      _timer.reset();
      _play();
    } else if (!old.ready && widget.ready) {
      _play();
    }
  }

  /// Runs the timer from where it is, if the photo is ready.
  void _play() {
    if (widget.ready) _timer.forward();
  }

  @override
  void dispose() {
    _timer.dispose();
    super.dispose();
  }

  void _onTimerStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed) {
      context.read<CountryStoryCubit>().next();
    }
  }

  Future<void> _edit() async {
    _timer.stop();
    await widget.onEdit();
    if (mounted) _play();
  }

  void _onTapUp(TapUpDetails details, double width) {
    final cubit = context.read<CountryStoryCubit>();
    if (details.localPosition.dx >= width * AppSizes.storyBackTapFraction) {
      cubit.next();
    } else if (widget.index == 0) {
      _timer.reset();
      _play();
    } else {
      cubit.previous();
    }
  }

  @override
  Widget build(BuildContext context) {
    final insets = MediaQuery.viewPaddingOf(context);
    final progressTop = insets.top + AppSizes.storyProgressTop;
    return SwipeDownToDismiss(
      onDismiss: widget.onClose,
      onDragStart: _timer.stop,
      onDragCancel: _play,
      child: LayoutBuilder(
        builder: (context, constraints) => GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapUp: (d) => _onTapUp(d, constraints.maxWidth),
          onLongPressStart: (_) => _timer.stop(),
          onLongPressEnd: (_) => _play(),
          child: Stack(
            fit: StackFit.expand,
            children: [
              _buildPhoto(),
              const _Scrim(),
              if (!widget.ready)
                const IgnorePointer(
                  child: AppLoadingIndicator(color: AppColors.textOnPhoto),
                ),
              Positioned(
                top: progressTop,
                left: AppSizes.storyProgressInset,
                right: AppSizes.storyProgressInset,
                child: StoryProgressBar(
                  count: widget.story.moments.length,
                  index: widget.index,
                  progress: _timer,
                ),
              ),
              Positioned(
                top: progressTop + AppSizes.storyHeaderTop,
                left: AppSizes.storyHeaderInset,
                right: AppSizes.storyHeaderInset,
                child: StoryHeader(
                  story: widget.story,
                  onEdit: _edit,
                  onClose: widget.onClose,
                ),
              ),
              Positioned(
                left: AppSizes.storyCaptionLeft,
                right: AppSizes.storyCaptionLeft,
                bottom: math.max(
                  AppSizes.storyCaptionBottom,
                  insets.bottom + AppSizes.lg,
                ),
                child: _Caption(moment: widget.story.moments[widget.index]),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPhoto() {
    final image = widget.image;
    if (image == null) return const SizedBox.shrink();
    return Image.memory(
      image,
      fit: BoxFit.cover,
      gaplessPlayback: true,
      errorBuilder: (_, _, _) => const SizedBox.shrink(),
    );
  }
}

/// Where and when the photo was taken. No place names yet, so the date
/// takes the place pill.
class _Caption extends StatelessWidget {
  const _Caption({required this.moment});

  final StoryMoment moment;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomLeft,
      child: AppPill(
        label:
            '${AppStrings.pinEmoji} ${context.l10n.dayWithWeekday(moment.takenAt)}',
      ),
    );
  }
}

/// Dark at the top and bottom so the white text stays readable.
class _Scrim extends StatelessWidget {
  const _Scrim();

  @override
  Widget build(BuildContext context) {
    return const IgnorePointer(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.storyScrim,
              AppColors.scrimClear,
              AppColors.scrimClear,
              AppColors.storyScrim,
            ],
            stops: [
              0,
              AppSizes.storyScrimClearFrom,
              AppSizes.storyScrimClearTo,
              1,
            ],
          ),
        ),
      ),
    );
  }
}
