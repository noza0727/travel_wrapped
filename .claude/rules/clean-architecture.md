---
paths:
  - "lib/domain/**/*.dart"
  - "lib/data/**/*.dart"
---

# Clean Architecture — Domain & Data Layers

> **Travel Wrapped:** Dio and remote data sources in the examples are for the later backend phase. Until the backend is started, data comes only from local sources (photo library, local storage).

## Use Case pattern

Every use case is a single class with a single `call()` method.

```dart
// Base interface in domain/usecases/usecase.dart
abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

// Concrete use case
class GetUserProfileUseCase implements UseCase<UserProfile, UserIdParams> {
  final UserRepository _repo;
  GetUserProfileUseCase(this._repo);

  @override
  Future<Either<Failure, UserProfile>> call(UserIdParams params) =>
      _repo.getUserProfile(params.userId);
}

// Params objects use Equatable
class UserIdParams extends Equatable {
  final String userId;
  const UserIdParams({required this.userId});
  @override
  List<Object?> get props => [userId];
}

// For use cases with no params
class NoParams extends Equatable {
  @override
  List<Object?> get props => [];
}
```

## Repository pattern

```dart
// domain/repositories/user_repository.dart — abstract only
abstract class UserRepository {
  Future<Either<Failure, UserProfile>> getUserProfile(String userId);
  Future<Either<Failure, void>> updateProfile(UserProfile profile);
}

// data/repositories/user_repository_impl.dart — concrete
class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource _remote;
  final UserLocalDataSource _local;

  UserRepositoryImpl(this._remote, this._local);

  @override
  Future<Either<Failure, UserProfile>> getUserProfile(String userId) async {
    try {
      final model = await _remote.fetchUser(userId);
      await _local.cacheUser(model);
      return Right(model.toEntity());
    } on ServerException catch (e) {
      try {
        final cached = await _local.getCachedUser(userId);
        return Right(cached.toEntity());
      } on CacheException {
        return Left(ServerFailure(e.message));
      }
    } on NetworkException {
      return const Left(NetworkFailure());
    }
  }
}
```

## DataSource pattern

```dart
// Abstract interface
abstract class UserRemoteDataSource {
  Future<UserModel> fetchUser(String userId);
}

// Implementation — throws typed exceptions, never returns Either
class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final Dio _dio;
  UserRemoteDataSourceImpl(this._dio);

  @override
  Future<UserModel> fetchUser(String userId) async {
    try {
      final response = await _dio.get('/users/$userId');
      return UserModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError) throw const NetworkException();
      throw ServerException(message: e.response?.data['message'] ?? 'Server error');
    }
  }
}
```

## Model pattern

```dart
// data/models/user_model.dart
@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required String id,
    required String name,
    required String email,
    String? avatarUrl,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);
}

// Mapper extension — models know how to become entities
extension UserModelMapper on UserModel {
  User toEntity() => User(id: id, name: name, email: email, avatarUrl: avatarUrl);
}
```

## Error classes

```dart
// core/errors/exceptions.dart — thrown by datasources
abstract class AppException implements Exception {
  final String message;
  const AppException(this.message);
}
class ServerException extends AppException {
  const ServerException({required super.message});
}
class CacheException extends AppException {
  const CacheException({String message = 'Cache error'}) : super(message);
}
class NetworkException extends AppException {
  const NetworkException() : super('No internet connection');
}

// core/errors/failures.dart — returned by repositories
abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);
  @override
  List<Object?> get props => [message];
}
class ServerFailure extends Failure { const ServerFailure(super.message); }
class CacheFailure extends Failure { const CacheFailure(super.message); }
class NetworkFailure extends Failure { const NetworkFailure() : super('No internet connection'); }
```

## Rules

- Use `Either<Failure, T>` from `fpdart` for all repository and use case return types.
- Never return `null` or throw exceptions across layer boundaries.
- DataSources throw typed `AppException` subclasses. Repositories catch them and return `Left(Failure)`.
- Entities in `domain/entities/` are pure Dart — no JSON, no Flutter imports, no `fromJson`.
- Models in `data/models/` are freezed + json_serializable and have `.toEntity()` extension methods.
- All external calls (HTTP, DB, device sensors) live in datasources only — never in repositories or use cases.
- One use case class per action. Never combine "get" and "update" in one use case.
