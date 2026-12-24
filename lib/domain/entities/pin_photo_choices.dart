import 'package:equatable/equatable.dart';
import 'package:travel_wrapped/domain/entities/journey.dart';

/// The photos the user chose to show on the map instead of the automatic
/// ones: gallery asset IDs only, oldest choice first.
///
/// A choice belongs to whichever place contains that photo, so it survives
/// trips being rebuilt (every launch) or the trip rules changing.
class PinPhotoChoices extends Equatable {
  /// Creates choices from [ids], oldest first.
  const PinPhotoChoices(this.ids);

  /// No photo chosen anywhere.
  static const none = PinPhotoChoices([]);

  final List<String> ids;

  /// The chosen photo among [placePhotoIds], if any; the newest choice
  /// wins when places were merged.
  String? forPlace(List<String> placePhotoIds) {
    final photos = placePhotoIds.toSet();
    return ids.reversed.where(photos.contains).firstOrNull;
  }

  /// Choices with [photoId] shown for the place made of [placePhotoIds],
  /// replacing its earlier choice; `null` goes back to the automatic one.
  PinPhotoChoices choose(List<String> placePhotoIds, String? photoId) {
    final photos = placePhotoIds.toSet();
    return PinPhotoChoices([
      for (final id in ids)
        if (!photos.contains(id)) id,
      ?photoId,
    ]);
  }

  /// [journeys] with every place showing its chosen photo.
  List<Journey> applyTo(List<Journey> journeys) => [
    for (final j in journeys)
      j.withStops([
        for (final s in j.stops) s.withChosenPhoto(forPlace(s.photoIds)),
      ]),
  ];

  @override
  List<Object?> get props => [ids];
}
