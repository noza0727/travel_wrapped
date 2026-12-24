import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_icons.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/core/constants/recap_strings.dart';
import 'package:travel_wrapped/core/theme/app_theme.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/travel_recap.dart';
import 'package:travel_wrapped/presentation/common/story_gestures.dart';
import 'package:travel_wrapped/presentation/features/country_story/widgets/story_progress_bar.dart';
import 'package:travel_wrapped/presentation/features/recap/bloc/recap_cubit.dart';
import 'package:travel_wrapped/presentation/features/recap/bloc/recap_state.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_fave_slide.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_slide_style.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_slide_view.dart';
import 'package:travel_wrapped/presentation/features/recap/widgets/recap_summary_backdrop.dart';

/// Plays the recap slides one after another; tap left/right to step,
/// touch and hold to pause, pull down to close. The last slide waits for a button.
class RecapPlayer extends StatefulWidget {
  const RecapPlayer({
    super.key,
    required this.recap,
    required this.slide,
    required this.photos,
    required this.outlines,
    required this.countryLabels,
    required this.onClose,
    required this.onShare,
  });

  final TravelRecap recap;
  final RecapSlide slide;
  final Map<String, Uint8List> photos;
  final List<CountryOutline> outlines;
  final Map<String, GeoPoint> countryLabels;
  final VoidCallback onClose;
  final VoidCallback onShare;

  @override
  State<RecapPlayer> createState() => _RecapPlayerState();
}

class _RecapPlayerState extends State<RecapPlayer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _timer = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: RecapSizes.slideMs),
  )..addStatusListener(_onTimerStatus);

  List<RecapSlide> get _slides => widget.recap.slides;
  int get _index => _slides.indexOf(widget.slide);
  bool get _isFirst => _index == 0;
  bool get _isLast => _index == _slides.length - 1;

  @override
  void initState() {
    super.initState();
    _timer.forward();
  }

  @override
  void didUpdateWidget(RecapPlayer old) {
    super.didUpdateWidget(old);
    if (old.slide != widget.slide) _timer.forward(from: 0);
  }

  @override
  void dispose() {
    _timer.dispose();
    super.dispose();
  }

  void _onTimerStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && !_isLast) {
      context.read<RecapCubit>().next();
    }
  }

  /// Carries on playing unless the slide has already finished.
  void _resume() {
    if (!_timer.isCompleted) _timer.forward();
  }

  void _forward() {
    // On the last slide a tap forward just fills its bar.
    _isLast ? _timer.value = 1 : context.read<RecapCubit>().next();
  }

  void _back() {
    _isFirst ? _timer.forward(from: 0) : context.read<RecapCubit>().previous();
  }

  /// Stops playback first, so the story can't finish during the close
  /// and close a second time.
  void _close() {
    _timer.stop();
    widget.onClose();
  }

  @override
  Widget build(BuildContext context) {
    final slide = widget.slide;
    final insets = MediaQuery.viewPaddingOf(context);
    final progressTop = insets.top + AppSizes.storyProgressTop;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: slide.isDark ? AppTheme.overlayOnDark : AppTheme.overlayOnLight,
      child: StoryGestures(
        onPause: _timer.stop,
        onResume: _resume,
        onForward: _forward,
        onBack: _back,
        onDismiss: widget.onClose,
        builder: (context, held) => AnimatedContainer(
          duration: const Duration(milliseconds: RecapSizes.slideFadeMs),
          color: slide.background,
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (slide == RecapSlide.favorite)
                RecapFaveBackdrop(
                  photo: widget.photos[widget.recap.favorite?.photoId],
                ),
              if (slide == RecapSlide.summary)
                RecapSummaryBackdrop(
                  photos: [
                    for (final id in widget.recap.wallPhotoIds)
                      ?widget.photos[id],
                  ],
                  progress: _timer,
                ),
              Padding(
                padding: EdgeInsets.only(
                  top: insets.top + RecapSizes.contentTop,
                  bottom: insets.bottom + RecapSizes.bottomInset,
                ),
                child: RecapSlideView(
                  slide: slide,
                  recap: widget.recap,
                  photos: widget.photos,
                  outlines: widget.outlines,
                  countryLabels: widget.countryLabels,
                  progress: _timer,
                  onShare: widget.onShare,
                  onBack: _close,
                ),
              ),
              Positioned(
                top: progressTop,
                left: AppSizes.storyProgressInset,
                right: AppSizes.storyProgressInset,
                child: StoryControls(
                  held: held,
                  child: StoryProgressBar(
                    count: _slides.length,
                    index: _index,
                    progress: _timer,
                    trackColor: slide.isDark
                        ? AppColors.recapTrackOnBlue
                        : AppColors.recapTrack,
                    fillColor: slide.ink,
                  ),
                ),
              ),
              Positioned(
                top: progressTop + RecapSizes.closeTop,
                right: RecapSizes.closeRight,
                child: StoryControls(
                  held: held,
                  child: _CloseButton(color: slide.ink, onTap: _close),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Round see-through ✕ in the top right corner.
class _CloseButton extends StatelessWidget {
  const _CloseButton({required this.color, required this.onTap});

  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: RecapStrings.close,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: RecapSizes.closeSize,
          height: RecapSizes.closeSize,
          decoration: const BoxDecoration(
            color: AppColors.recapClose,
            shape: BoxShape.circle,
          ),
          child: Icon(AppIcons.close, size: RecapSizes.closeIcon, color: color),
        ),
      ),
    );
  }
}
