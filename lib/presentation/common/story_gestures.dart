import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/presentation/common/swipe_down_to_dismiss.dart';

/// Instagram-style story gestures, shared by country stories and the recap:
/// - touching the screen pauses at once; letting go resumes;
/// - a quick tap on the right goes forward, on the left back;
/// - a press longer than [AppSizes.storyHoldMs] is a hold: no step, and
///   [builder] is told to hide the controls until the finger lifts;
/// - pulling down closes.
class StoryGestures extends StatefulWidget {
  const StoryGestures({
    super.key,
    required this.builder,
    required this.onPause,
    required this.onResume,
    required this.onForward,
    required this.onBack,
    required this.onDismiss,
  });

  /// Builds the story; `held` is true while a hold hides the controls.
  final Widget Function(BuildContext context, bool held) builder;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onForward;
  final VoidCallback onBack;
  final VoidCallback onDismiss;

  @override
  State<StoryGestures> createState() => _StoryGesturesState();
}

class _StoryGesturesState extends State<StoryGestures> {
  /// Fingers on the screen; playback resumes when the last one lifts.
  var _pointers = 0;
  var _held = false;

  /// Whether the current press lasted long enough to be a hold. Kept
  /// after the finger lifts (unlike [_held]) so the tap that follows the
  /// lift knows not to step.
  var _wasHold = false;
  Timer? _holdTimer;

  /// A pull-down is on: it resumes playback itself if it springs back,
  /// so lifting the finger must not.
  var _dragging = false;

  /// Closing: nothing may resume playback any more, or the story could
  /// finish during the close and close a second time.
  var _closing = false;

  @override
  void dispose() {
    _holdTimer?.cancel();
    super.dispose();
  }

  void _onDown(PointerDownEvent _) {
    if (_pointers++ > 0) return;
    _wasHold = false;
    widget.onPause();
    _holdTimer = Timer(
      const Duration(milliseconds: AppSizes.storyHoldMs),
      () => setState(() => _held = _wasHold = true),
    );
  }

  void _onUp(PointerEvent _) {
    if (_pointers == 0 || --_pointers > 0) return;
    _holdTimer?.cancel();
    if (_held) setState(() => _held = false);
    if (!_dragging && !_closing) widget.onResume();
  }

  /// A pull-down is not a hold: the controls stay while dragging.
  void _onDragStart() {
    _dragging = true;
    _holdTimer?.cancel();
    if (_held) setState(() => _held = false);
    widget.onPause();
  }

  /// The pull sprang back: play on.
  void _onDragCancel() {
    _dragging = false;
    if (!_closing) widget.onResume();
  }

  void _onDismiss() {
    _closing = true;
    _dragging = false;
    widget.onPause();
    widget.onDismiss();
  }

  void _onTapUp(TapUpDetails details, double width) {
    // Letting go after a hold only resumes.
    if (_wasHold) return;
    if (details.localPosition.dx >= width * AppSizes.storyBackTapFraction) {
      widget.onForward();
    } else {
      widget.onBack();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SwipeDownToDismiss(
      onDismiss: _onDismiss,
      onDragStart: _onDragStart,
      onDragCancel: _onDragCancel,
      child: Listener(
        onPointerDown: _onDown,
        onPointerUp: _onUp,
        onPointerCancel: _onUp,
        child: LayoutBuilder(
          builder: (context, constraints) => GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapUp: (d) => _onTapUp(d, constraints.maxWidth),
            child: widget.builder(context, _held),
          ),
        ),
      ),
    );
  }
}

/// Fades [child] (story controls) out while a hold is on.
class StoryControls extends StatelessWidget {
  const StoryControls({super.key, required this.held, required this.child});

  final bool held;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: held,
      child: AnimatedOpacity(
        opacity: held ? 0 : 1,
        duration: const Duration(milliseconds: AppSizes.storyControlsFadeMs),
        child: child,
      ),
    );
  }
}
