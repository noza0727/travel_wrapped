import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/recap_sizes.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';

/// A still map in a white rounded frame, fitted to [fit]. No tiles and
/// no network: [layers] draw everything on the water color.
class RecapMapCard extends StatelessWidget {
  const RecapMapCard({
    super.key,
    required this.fit,
    required this.layers,
    this.maxZoom = RecapSizes.mapMaxZoom,
  });

  /// Points that must be in view.
  final List<LatLng> fit;
  final List<Widget> layers;
  final double maxZoom;

  @override
  Widget build(BuildContext context) {
    const inner = RecapSizes.mapRadius - RecapSizes.mapBorder;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(RecapSizes.mapRadius),
        boxShadow: AppShadows.photo,
      ),
      child: Padding(
        padding: const EdgeInsets.all(RecapSizes.mapBorder),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(inner),
          // Taps belong to the recap (next / previous), not the map.
          child: IgnorePointer(
            child: FlutterMap(
              options: MapOptions(
                backgroundColor: AppColors.mapWater,
                interactionOptions: const InteractionOptions(
                  flags: InteractiveFlag.none,
                ),
                initialCameraFit: fit.isEmpty
                    ? null
                    : CameraFit.coordinates(
                        coordinates: fit,
                        maxZoom: maxZoom,
                        padding: const EdgeInsets.all(RecapSizes.mapFitPadding),
                      ),
              ),
              children: layers,
            ),
          ),
        ),
      ),
    );
  }
}
