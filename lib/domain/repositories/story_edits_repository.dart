import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/story_edits.dart';

/// Stores the user's cover and story photo choices on the device.
abstract class StoryEditsRepository {
  /// Returns saved edits by country code.
  Future<Either<Failure, Map<String, StoryEdits>>> all();

  /// Saves [edits] for the country [code]; empty edits are removed.
  Future<Either<Failure, Unit>> save(String code, StoryEdits edits);
}
