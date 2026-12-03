import 'package:travel_wrapped/core/errors/exceptions.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';

/// Holds the latest scan. In memory until a local storage package is chosen.
abstract class ScanCacheDataSource {
  /// Stores [scan].
  Future<void> write(LibraryScan scan);

  /// Returns the stored scan. Throws [CacheException] if there is none.
  Future<LibraryScan> read();
}

/// In-memory [ScanCacheDataSource]; cleared when the app restarts.
class ScanMemoryDataSource implements ScanCacheDataSource {
  LibraryScan? _scan;

  @override
  Future<void> write(LibraryScan scan) async => _scan = scan;

  @override
  Future<LibraryScan> read() async => _scan ?? (throw const CacheException());
}
