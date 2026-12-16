import 'package:flutter_map/flutter_map.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/home_area.dart';
import 'package:travel_wrapped/presentation/common/country_polygons.dart';
import 'package:travel_wrapped/presentation/features/pick_home/widgets/pick_home_map.dart';

/// Small still map of the area around home, drawn from bundled borders
/// with a dot. No city names, no geocoding, no network.
class HomeAreaMap extends StatelessWidget {
  const HomeAreaMap({super.key, required this.home, required this.outlines});

  final HomeArea home;
  final List<CountryOutline> outlines;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: FlutterMap(
        // A new map when home moves, so the camera opens on the new dot.
        key: ValueKey(home.center),
        options: MapOptions(
          initialCenter: home.center.latLng,
          initialZoom: AppSizes.homeMapZoom,
          backgroundColor: AppColors.mapWater,
          interactionOptions: const InteractionOptions(
            flags: InteractiveFlag.none,
          ),
        ),
        children: [
          PolygonLayer(
            polygons: CountryPolygons.around(
              outlines,
              home.center,
              spanDeg: AppSizes.homeMapSpanDeg,
              visitedCode: home.country.code,
            ),
          ),
          HomeDotLayer(point: home.center),
        ],
      ),
    );
  }
}
