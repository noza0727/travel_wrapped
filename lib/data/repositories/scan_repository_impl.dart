import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/exceptions.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/data/datasources/scan_cache_data_source.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/repositories/scan_repository.dart';

/// [ScanRepository] backed by a [ScanCacheDataSource].
class ScanRepositoryImpl implements ScanRepository {
  const ScanRepositoryImpl(this._cache);

  final ScanCacheDataSource _cache;

  @override
  Future<Either<Failure, Unit>> save(LibraryScan scan) async {
    await _cache.write(scan);
    return const Right(unit);
  }

  @override
  Future<Either<Failure, LibraryScan>> latest() async {
    try {
      return Right(await _cache.read());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }
}
