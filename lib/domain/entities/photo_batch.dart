import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/domain/entities/library_photo.dart';

/// One page of photos read from the gallery, with overall progress.
class PhotoBatch extends Equatable {
  /// Creates a batch.
  const PhotoBatch({
    required this.photos,
    required this.scanned,
    required this.total,
  });

  final List<LibraryPhoto> photos;

  /// Photos read so far, including this batch.
  final int scanned;

  /// Photos in the library.
  final int total;

  @override
  List<Object?> get props => [photos, scanned, total];
}
