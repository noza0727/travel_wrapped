/// Base exception thrown by data sources and caught by repositories.
abstract class AppException implements Exception {
  const AppException(this.message);

  final String message;
}

/// The device photo library could not be accessed.
class PhotoLibraryException extends AppException {
  const PhotoLibraryException([super.message = 'Photo library error']);
}

/// The bundled country borders could not be loaded.
class GeoDataException extends AppException {
  const GeoDataException([super.message = 'Could not load country borders']);
}

/// Nothing is stored in the local cache yet.
class CacheException extends AppException {
  const CacheException([super.message = 'Nothing saved yet']);
}
