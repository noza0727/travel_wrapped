import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/journey_stop.dart';

/// The name shown for a stop on the map.
///
/// City names come from [names] (looked up on the device for now, by the
/// backend later; see docs/backend-migration.md). A stop without one yet,
/// e.g. while offline, shows its country.
class PlaceLabel {
  PlaceLabel._();

  /// Name of [stop] for pins and lists.
  static String of(JourneyStop stop, Map<GeoPoint, String> names) =>
      names[stop.center] ?? stop.country.name;
}
