import 'package:equatable/equatable.dart';
import 'package:fpdart/fpdart.dart';

import 'package:travel_wrapped/core/errors/failures.dart';

/// A single business action that returns [T] or a [Failure].
abstract class UseCase<T, Params> {
  /// Runs the action.
  Future<Either<Failure, T>> call(Params params);
}

/// A business action that reports several results over time.
abstract class StreamUseCase<T, Params> {
  /// Runs the action.
  Stream<Either<Failure, T>> call(Params params);
}

/// Parameters for use cases that need none.
class NoParams extends Equatable {
  /// Creates empty parameters.
  const NoParams();

  @override
  List<Object?> get props => [];
}
