import 'package:flutter_map/flutter_map.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';
import 'package:travel_wrapped/core/constants/map_sizes.dart';
import 'package:travel_wrapped/core/theme/app_shadows.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/presentation/common/country_polygons.dart';

/// A [FlutterMap] child: a 🏠 badge where the user's home is, where every
/// trip's first leg starts. On the device's own map only, never shared.
class HomeMarkerLayer extends StatelessWidget {
  const HomeMarkerLayer({super.key, required this.home});

  final GeoPoint home;

  @override
  Widget build(BuildContext context) {
    return MarkerLayer(
      markers: [
        Marker(
          point: home.latLng,
          width: MapSizes.homeMarker,
          height: MapSizes.homeMarker,
          // Taps go to the map, so a stop under home stays easy to hit.
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.homeDot,
                  width: MapSizes.homeMarkerBorder,
                ),
                boxShadow: AppShadows.badge,
              ),
              child: Center(
                child: Text(
                  AppStrings.homeMarker,
                  textScaler: TextScaler.noScaling,
                  style: Theme.of(context).textTheme.titleSmall
                      ?.copyWith(fontSize: MapSizes.homeMarkerEmoji),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
