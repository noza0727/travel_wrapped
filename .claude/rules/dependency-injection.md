---
paths:
  - "lib/core/di/**/*.dart"
  - "lib/main.dart"
---

# Dependency Injection — get_it

> **Travel Wrapped:** Dio and Hive in the examples are illustrative. Register only packages that are actually in pubspec.yaml. The local storage package is not chosen yet; ask before adding one.

Use `get_it` with manual registration. No code generation for DI (no injectable, no auto_route DI).

## Registration template

```dart
// core/di/injection.dart
final getIt = GetIt.instance;

Future<void> configureDependencies() async {
  _registerCore();
  _registerDataSources();
  _registerRepositories();
  _registerUseCases();
  _registerBlocs();
}

void _registerCore() {
  final dio = Dio(BaseOptions(
    baseUrl: Env.apiBaseUrl,
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ))
    ..interceptors.add(AuthInterceptor())
    ..interceptors.add(LogInterceptor(responseBody: kDebugMode));

  getIt.registerSingleton<Dio>(dio);
}

void _registerDataSources() {
  getIt.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(getIt()),
  );
  getIt.registerLazySingleton<UserLocalDataSource>(
    () => UserLocalDataSourceImpl(),
  );
}

void _registerRepositories() {
  getIt.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(getIt(), getIt()),
  );
}

void _registerUseCases() {
  getIt.registerFactory(() => GetUserProfileUseCase(getIt()));
  getIt.registerFactory(() => UpdateUserProfileUseCase(getIt()));
}

void _registerBlocs() {
  // Always factory — never singleton
  getIt.registerFactory(() => AuthBloc(getIt()));
  getIt.registerFactory(() => ProfileCubit(getIt()));
}
```

## main.dart

```dart
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await configureDependencies();
  runApp(const App());
}
```

## Rules

- **Blocs/Cubits**: always `registerFactory` — new instance per page, never shared.
- **Repositories**: always `registerLazySingleton` — one instance, created on first use.
- **DataSources**: always `registerLazySingleton`.
- **Dio / external services**: `registerSingleton` (created immediately at startup).
- Call `configureDependencies()` in `main()` before `runApp()`.
- Never call `getIt<T>()` inside widget `build()` methods. Inject into widgets via `BlocProvider(create: (_) => getIt<MyCubit>())` in the router.
- Split `_registerX()` into private methods by layer to keep the file readable.
