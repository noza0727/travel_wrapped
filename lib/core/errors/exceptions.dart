/// Base exception thrown by data sources and caught by repositories.
abstract class AppException implements Exception {
  const AppException(this.message);

  final String message;
}

/// The device photo library could not be accessed.
class PhotoLibraryException extends AppException {
  const PhotoLibraryException([super.message = 'Photo library error']);
}

/// The photo is only in iCloud and could not be downloaded, e.g. offline.
class PhotoInCloudException extends PhotoLibraryException {
  const PhotoInCloudException([super.message = 'Photo is only in iCloud']);
}

/// The bundled country borders could not be loaded.
class GeoDataException extends AppException {
  const GeoDataException([super.message = 'Could not load country borders']);
}

/// A place name couldn't be looked up (offline or rate limited).
class PlaceNameException extends AppException {
  const PlaceNameException([super.message = 'Could not name this place']);
}

/// Nothing is stored in the local cache yet.
class CacheException extends AppException {
  const CacheException([super.message = 'Nothing saved yet']);
}
