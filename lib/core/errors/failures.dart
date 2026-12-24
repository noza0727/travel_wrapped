import 'package:equatable/equatable.dart';

/// Base failure returned by repositories inside `Left`.
sealed class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

/// The device photo library could not be accessed.
class PhotoLibraryFailure extends Failure {
  const PhotoLibraryFailure(super.message);
}

/// The bundled country borders could not be loaded.
class GeoDataFailure extends Failure {
  const GeoDataFailure(super.message);
}

/// Reading or writing locally stored data failed.
class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

/// A country has no photos taken away from home.
class NoCountryPhotosFailure extends Failure {
  const NoCountryPhotosFailure() : super('No photos for this country');
}
