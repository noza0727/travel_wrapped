import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';

/// Keeps the latest finished library scan for the other screens.
abstract class ScanRepository {
  /// Stores [scan] as the latest result.
  Future<Either<Failure, Unit>> save(LibraryScan scan);

  /// Returns the latest stored scan.
  Future<Either<Failure, LibraryScan>> latest();
}
