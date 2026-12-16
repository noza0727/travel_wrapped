import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';

/// Names places ("Bangkok") from coordinates. Today an on-device geocoder
/// with a local cache; later the backend (see docs/backend-migration.md).
/// Never pass home: its location must not leave the device.
abstract class PlaceNameRepository {
  /// Names of the [points] that could be named. Points without a name
  /// (open sea, offline, rate limited) are left out and can be asked again.
  Future<Either<Failure, Map<GeoPoint, String>>> names(List<GeoPoint> points);
}
