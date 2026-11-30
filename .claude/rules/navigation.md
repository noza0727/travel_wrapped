---
paths:
  - "lib/core/router/**/*.dart"
---

# Navigation — go_router

Use `go_router` exclusively. Never use `Navigator.push`, `Navigator.pushNamed`, or `MaterialPageRoute` directly.

## Router setup

```dart
// core/router/app_router.dart
final appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  debugLogDiagnostics: kDebugMode,
  redirect: (context, state) {
    final isLoggedIn = getIt<AuthCubit>().state is AuthenticatedState;
    final isAuthRoute = state.uri.path.startsWith('/auth');
    if (!isLoggedIn && !isAuthRoute) return AppRoutes.login;
    if (isLoggedIn && isAuthRoute) return AppRoutes.home;
    return null;
  },
  routes: [
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<AuthBloc>(),
        child: const LoginPage(),
      ),
    ),
    ShellRoute(
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(
          path: AppRoutes.home,
          builder: (_, __) => BlocProvider(
            create: (_) => getIt<HomeCubit>()..load(),
            child: const HomePage(),
          ),
        ),
        GoRoute(
          path: AppRoutes.profile,
          builder: (context, state) => BlocProvider(
            create: (_) => getIt<ProfileCubit>()
              ..load(state.pathParameters['userId']!),
            child: ProfilePage(userId: state.pathParameters['userId']!),
          ),
        ),
      ],
    ),
  ],
);

// core/router/app_routes.dart
class AppRoutes {
  AppRoutes._();
  static const login = '/auth/login';
  static const home = '/home';
  static const profile = '/profile/:userId';

  static String profilePath(String userId) => '/profile/$userId';
}
```

## Rules

- All route paths are constants in `core/router/app_routes.dart`.
- Auth redirect logic lives **only** in the GoRouter — not in widgets or blocs.
- BlocProviders are created inside each `GoRoute.builder` — never at the `MaterialApp` level unless truly global.
- Trigger use case loading (`..load()`) in `BlocProvider.create`, not in `initState`.
- Use `context.go()` to replace the stack (e.g., after login). Use `context.push()` to push on top.
- Use `context.pop()` to go back. Use `context.canPop()` before calling `pop()` in edge cases.
- Parameterized paths use `state.pathParameters['key']`. Query params use `state.uri.queryParameters['key']`.
- Never hardcode path strings outside of `app_routes.dart`.
