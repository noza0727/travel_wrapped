import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/repositories/scan_repository.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Returns the most recent finished library scan.
class GetLatestScanUseCase implements UseCase<LibraryScan, NoParams> {
  /// Creates the use case.
  const GetLatestScanUseCase(this._repository);

  final ScanRepository _repository;

  @override
  Future<Either<Failure, LibraryScan>> call(NoParams params) =>
      _repository.latest();
}
