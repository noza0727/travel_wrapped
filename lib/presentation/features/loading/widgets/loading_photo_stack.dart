import 'dart:math' as math;
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_images.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';
import 'package:travel_wrapped/presentation/common/photo_card.dart';

/// Three stacked photos; the front one gently wobbles while scanning.
///
/// The front photo is the latest found country's photo ([spotlight]); until
/// the first country is found it flips through sample shots.
/// Laid out on a fixed design canvas; the parent scales it to fit.
class LoadingPhotoStack extends StatefulWidget {
  const LoadingPhotoStack({super.key, this.spotlight, required this.done});

  final Uint8List? spotlight;
  final bool done;

  @override
  State<LoadingPhotoStack> createState() => _LoadingPhotoStackState();
}

class _LoadingPhotoStackState extends State<LoadingPhotoStack>
    with SingleTickerProviderStateMixin {
  late final _wobble = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: AppSizes.loadingWobbleMs),
  )..repeat();

  @override
  void dispose() {
    _wobble.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: AppSizes.welcomeCanvasWidth,
      height: AppSizes.loadingCanvasHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: AppSizes.loadingStackTop,
            left: 0,
            right: 0,
            child: Center(
              child: SizedBox(
                width: AppSizes.loadingStackWidth,
                height: AppSizes.loadingStackHeight,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    _backPhoto(
                      AppImages.loadingBeach,
                      -AppSizes.loadingBackShift,
                      AppSizes.loadingBackLeftAngle,
                    ),
                    _backPhoto(
                      AppImages.loadingFood,
                      AppSizes.loadingBackShift,
                      AppSizes.loadingBackRightAngle,
                    ),
                    _buildFrontPhoto(),
                    Positioned(
                      right: AppSizes.loadingBadgeRight,
                      bottom: AppSizes.loadingBadgeBottom,
                      child: _SearchBadge(done: widget.done),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _backPhoto(String asset, double shift, double angle) {
    return Transform.translate(
      offset: Offset(shift, 0),
      child: _card(AssetImage(asset), angle, AppShadows.photoSoft),
    );
  }

  Widget _buildFrontPhoto() {
    return AnimatedBuilder(
      animation: _wobble,
      builder: (context, _) {
        final t = _wobble.value;
        final angle = widget.done
            ? 0.0
            : math.sin(t * 2 * math.pi) * AppSizes.loadingWobbleAngle;
        final bytes = widget.spotlight;
        final ImageProvider image = bytes != null
            ? MemoryImage(bytes)
            : AssetImage(_cycleImage(t));
        return _card(image, angle, AppShadows.photoRaised);
      },
    );
  }

  static String _cycleImage(double t) {
    const list = AppImages.loadingCycle;
    return list[(t * AppSizes.loadingStockSwaps).floor() % list.length];
  }

  static Widget _card(ImageProvider image, double angle, List<BoxShadow> s) {
    return PhotoCard(
      image: image,
      width: AppSizes.loadingStackWidth,
      height: AppSizes.loadingStackHeight,
      angleDegrees: angle,
      borderWidth: AppSizes.loadingPhotoBorder,
      radius: AppSizes.loadingPhotoRadius,
      shadows: s,
    );
  }
}

/// Blue circle with 🔍 while scanning, 🎉 when done.
class _SearchBadge extends StatelessWidget {
  const _SearchBadge({required this.done});

  final bool done;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.loadingBadgeSize,
      height: AppSizes.loadingBadgeSize,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        color: AppColors.blue,
        shape: BoxShape.circle,
        boxShadow: AppShadows.blueBadge,
      ),
      child: Text(
        done ? AppStrings.loadingDoneEmoji : AppStrings.loadingSearchEmoji,
        style: Theme.of(context).textTheme.titleMedium
            ?.copyWith(fontSize: AppSizes.flagEmojiXl, height: 1),
      ),
    );
  }
}
