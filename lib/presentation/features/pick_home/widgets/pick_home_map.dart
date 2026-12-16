import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_colors.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/domain/entities/country_outline.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/presentation/common/country_polygons.dart';

/// Offline world map drawn from bundled borders; one tap places home.
class PickHomeMap extends StatelessWidget {
  const PickHomeMap({
    super.key,
    required this.outlines,
    required this.start,
    required this.picked,
    required this.onPick,
  });

  /// Map centre when no home was detected: the whole world.
  static const _world = LatLng(20, 0);

  final List<CountryOutline> outlines;
  final GeoPoint? start;
  final GeoPoint? picked;
  final ValueChanged<GeoPoint> onPick;

  @override
  Widget build(BuildContext context) {
    final start = this.start;
    final picked = this.picked;
    return FlutterMap(
      options: MapOptions(
        initialCenter: start?.latLng ?? _world,
        initialZoom: start == null
            ? AppSizes.pickHomeWorldZoom
            : AppSizes.pickHomeZoom,
        minZoom: AppSizes.pickHomeMinZoom,
        maxZoom: AppSizes.pickHomeMaxZoom,
        backgroundColor: AppColors.mapWater,
        interactionOptions: const InteractionOptions(
          flags: InteractiveFlag.all & ~InteractiveFlag.rotate,
        ),
        onTap: (_, point) => onPick(GeoPoint(point.latitude, point.longitude)),
      ),
      children: [
        PolygonLayer(polygons: CountryPolygons.all(outlines)),
        if (picked != null) HomeDotLayer(point: picked),
      ],
    );
  }
}

/// The coral home dot with a white ring. Only on the user's own home screens.
class HomeDotLayer extends StatelessWidget {
  const HomeDotLayer({super.key, required this.point});

  final GeoPoint point;

  @override
  Widget build(BuildContext context) {
    return CircleLayer(
      circles: [
        CircleMarker(
          point: point.latLng,
          radius: AppSizes.homeDotRadius,
          color: AppColors.homeDot,
          borderColor: AppColors.surface,
          borderStrokeWidth: AppSizes.homeDotRing,
        ),
      ],
    );
  }
}
