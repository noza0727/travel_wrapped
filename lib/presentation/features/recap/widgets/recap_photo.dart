import 'dart:math' as math;
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';

/// Tilted white-framed photo on a recap slide; grey until its bytes load.
class RecapPhoto extends StatelessWidget {
  const RecapPhoto({
    super.key,
    required this.bytes,
    required this.width,
    required this.height,
    required this.angleDegrees,
    this.border = RecapSizes.photoBorder,
    this.radius = RecapSizes.photoRadius,
  });

  final Uint8List? bytes;
  final double width;
  final double height;
  final double angleDegrees;
  final double border;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final image = bytes;
    return Transform.rotate(
      angle: angleDegrees * math.pi / 180,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.photoPlaceholder,
          border: Border.all(color: AppColors.surface, width: border),
          borderRadius: BorderRadius.circular(radius),
          boxShadow: AppShadows.recapPhoto,
          image: image == null
              ? null
              : DecorationImage(
                  image: MemoryImage(image),
                  fit: BoxFit.cover,
                  onError: (_, _) {},
                ),
        ),
      ),
    );
  }
}
