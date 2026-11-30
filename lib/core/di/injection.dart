import 'package:get_it/get_it.dart';

/// Global service locator.
final getIt = GetIt.instance;

/// Registers all dependencies. Data sources, repositories, use cases and
/// cubits are added here layer by layer as features are built.
Future<void> configureDependencies() async {}
