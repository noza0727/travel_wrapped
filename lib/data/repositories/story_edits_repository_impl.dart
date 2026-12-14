import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/exceptions.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/data/datasources/preferences_data_source.dart';
import 'package:travel_wrapped/data/models/story_edits_model.dart';
import 'package:travel_wrapped/domain/entities/story_edits.dart';
import 'package:travel_wrapped/domain/repositories/story_edits_repository.dart';

/// [StoryEditsRepository] stored on the device.
class StoryEditsRepositoryImpl implements StoryEditsRepository {
  const StoryEditsRepositoryImpl(this._source);

  final PreferencesDataSource _source;

  @override
  Future<Either<Failure, Map<String, StoryEdits>>> all() async {
    try {
      final stored = await _source.readStoryEdits();
      return Right(stored.map((code, m) => MapEntry(code, m.toEntity())));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, Unit>> save(String code, StoryEdits edits) async {
    try {
      final stored = {...await _source.readStoryEdits()};
      if (edits.isEmpty) {
        stored.remove(code);
      } else {
        stored[code] = StoryEditsModel.fromEntity(edits);
      }
      await _source.writeStoryEdits(stored);
      return const Right(unit);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }
}
