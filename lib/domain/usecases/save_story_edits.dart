import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';
import 'package:travel_wrapped/core/errors/failures.dart';
import 'package:travel_wrapped/domain/entities/story_edits.dart';
import 'package:travel_wrapped/domain/repositories/story_edits_repository.dart';
import 'package:travel_wrapped/domain/usecases/usecase.dart';

/// Saves the user's cover and story photo choices for one country.
class SaveStoryEditsUseCase implements UseCase<Unit, SaveStoryEditsParams> {
  /// Creates the use case.
  const SaveStoryEditsUseCase(this._repository);

  final StoryEditsRepository _repository;

  @override
  Future<Either<Failure, Unit>> call(SaveStoryEditsParams params) =>
      _repository.save(params.code, params.edits);
}

/// A country code and the edits to save for it.
class SaveStoryEditsParams extends Equatable {
  /// Creates params.
  const SaveStoryEditsParams(this.code, this.edits);

  final String code;
  final StoryEdits edits;

  @override
  List<Object?> get props => [code, edits];
}
