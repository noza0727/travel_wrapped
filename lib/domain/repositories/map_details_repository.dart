import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';

/// Base map details (names, rivers, lakes) from bundled public data.
abstract class MapDetailsRepository {
  /// Returns the base map details, fully offline.
  Future<Either<Failure, MapDetails>> details();
}
