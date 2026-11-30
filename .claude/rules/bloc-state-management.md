---
paths:
  - "lib/presentation/**/*.dart"
---

# State Management — Bloc / Cubit

Use `flutter_bloc` exclusively. Never use `setState` for business logic. Never use Provider or Riverpod.

## When to use each

| Scenario | Use |
|---|---|
| Simple toggle / form / local UI | **Cubit** |
| Complex flows with multiple events | **Bloc** |
| Global app-level state (auth, theme) | **Cubit** via top-level BlocProvider |

## Cubit template

```dart
@freezed
class FeatureState with _$FeatureState {
  const factory FeatureState.initial() = _Initial;
  const factory FeatureState.loading() = _Loading;
  const factory FeatureState.loaded(MyEntity data) = _Loaded;
  const factory FeatureState.error(String message) = _Error;
}

class FeatureCubit extends Cubit<FeatureState> {
  final GetFeatureUseCase _useCase;
  FeatureCubit(this._useCase) : super(const FeatureState.initial());

  Future<void> load(String id) async {
    emit(const FeatureState.loading());
    final result = await _useCase(Params(id: id));
    if (isClosed) return;
    result.fold(
      (failure) => emit(FeatureState.error(failure.message)),
      (data) => emit(FeatureState.loaded(data)),
    );
  }
}
```

## Bloc template

```dart
@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.loginRequested(String email, String password) = _LoginRequested;
  const factory AuthEvent.logoutRequested() = _LogoutRequested;
}

@freezed
class AuthState with _$AuthState {
  const factory AuthState.initial() = _Initial;
  const factory AuthState.loading() = _Loading;
  const factory AuthState.authenticated(User user) = _Authenticated;
  const factory AuthState.unauthenticated() = _Unauthenticated;
  const factory AuthState.failure(String message) = _Failure;
}

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase _loginUseCase;
  AuthBloc(this._loginUseCase) : super(const AuthState.initial()) {
    on<_LoginRequested>(_onLoginRequested);
  }

  Future<void> _onLoginRequested(_LoginRequested event, Emitter<AuthState> emit) async {
    emit(const AuthState.loading());
    final result = await _loginUseCase(LoginParams(email: event.email, password: event.password));
    result.fold(
      (failure) => emit(AuthState.failure(failure.message)),
      (user) => emit(AuthState.authenticated(user)),
    );
  }
}
```

## Rules

- States are always **sealed unions** with `freezed`. Never raw enums or plain classes.
- Always check `isClosed` before calling `emit()` after any `await`.
- Blocs/Cubits are provided at the **route level** via `BlocProvider`, not at `main.dart` unless truly global.
- Use `BlocConsumer` when you need both `builder` and `listener`.
- Use `BlocBuilder` for UI only. Use `BlocListener` for side-effects (navigation, snackbars) only.
- Never call `context.read<T>()` inside `build()`. Use `context.watch<T>()` for reactive reads; `context.read<T>()` inside callbacks only.

## BlocBuilder — always handle every state

```dart
BlocBuilder<FeatureCubit, FeatureState>(
  builder: (context, state) => state.when(
    initial: () => const SizedBox.shrink(),
    loading: () => const AppLoadingIndicator(),
    loaded: (data) => FeatureBody(data: data),
    error: (message) => AppErrorWidget(
      message: message,
      onRetry: () => context.read<FeatureCubit>().load(id),
    ),
  ),
)
```

No unhandled `orElse` shortcuts. Every state is explicitly handled.

`BlocListener` handles navigation on success and shows `SnackBar` on error.
