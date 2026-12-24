import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';

/// Lets the user pull [child] down to close it, like closing a story or
/// a full-screen photo:
/// it follows the finger, shrinks and fades its black backdrop to show
/// what is underneath, then closes or springs back on release.
class SwipeDownToDismiss extends StatefulWidget {
  const SwipeDownToDismiss({
    super.key,
    required this.child,
    required this.onDismiss,
    this.onDragStart,
    this.onDragCancel,
  });

  final Widget child;
  final VoidCallback onDismiss;

  /// Called when a pull starts, e.g. to pause playback.
  final VoidCallback? onDragStart;

  /// Called after a pull that wasn't far enough has sprung back.
  final VoidCallback? onDragCancel;

  @override
  State<SwipeDownToDismiss> createState() => _SwipeDownToDismissState();
}

class _SwipeDownToDismissState extends State<SwipeDownToDismiss>
    with SingleTickerProviderStateMixin {
  /// How far the child is pulled down, in logical pixels.
  late final AnimationController _offset = AnimationController.unbounded(
    vsync: this,
  );

  /// Whether a pull really started. A hold or tap that wins over the pull
  /// also "cancels" it; that must not resume playback.
  var _dragging = false;

  @override
  void dispose() {
    _offset.dispose();
    super.dispose();
  }

  void _onUpdate(DragUpdateDetails details) {
    _offset.value = math.max(0, _offset.value + details.delta.dy);
  }

  void _onStart() {
    _dragging = true;
    widget.onDragStart?.call();
  }

  void _onCancel() {
    if (_dragging) _springBack();
  }

  Future<void> _onEnd(DragEndDetails details, double height) async {
    final far = _offset.value > height * AppSizes.storyDismissFraction;
    final fast = (details.primaryVelocity ?? 0) > AppSizes.storyDismissVelocity;
    if (far || fast) {
      _dragging = false;
      widget.onDismiss();
      return;
    }
    await _springBack();
  }

  Future<void> _springBack() async {
    _dragging = false;
    await _offset.animateTo(
      0,
      duration: const Duration(milliseconds: AppSizes.storySnapBackMs),
      curve: Curves.easeOut,
    );
    if (mounted) widget.onDragCancel?.call();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final height = constraints.maxHeight;
        return GestureDetector(
          onVerticalDragStart: (_) => _onStart(),
          onVerticalDragUpdate: _onUpdate,
          onVerticalDragEnd: (d) => _onEnd(d, height),
          onVerticalDragCancel: _onCancel,
          child: AnimatedBuilder(
            animation: _offset,
            child: widget.child,
            builder: (context, child) {
              final pulled = (_offset.value / height).clamp(0.0, 1.0);
              final scale = 1 - pulled * (1 - AppSizes.storyDragMinScale);
              return ColoredBox(
                color: AppColors.storyBackground.withValues(alpha: 1 - pulled),
                child: Transform.translate(
                  offset: Offset(0, _offset.value),
                  child: Transform.scale(
                    scale: scale,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(
                        AppSizes.radiusXl * pulled * 4,
                      ),
                      child: child,
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
