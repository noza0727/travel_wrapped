import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/features/welcome/pages/welcome_page.dart';
import 'app_routes.dart';

/// App-wide [GoRouter].
final appRouter = GoRouter(
  initialLocation: AppRoutes.welcome,
  debugLogDiagnostics: kDebugMode,
  routes: [
    GoRoute(
      path: AppRoutes.welcome,
      builder: (context, state) => const WelcomePage(),
    ),
  ],
);
