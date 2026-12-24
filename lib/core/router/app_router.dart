import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:travel_wrapped/core/constants/app_sizes.dart';
import 'package:travel_wrapped/core/di/injection.dart';
import 'package:travel_wrapped/core/router/app_routes.dart';
import 'package:travel_wrapped/presentation/features/country_story/bloc/country_story_cubit.dart';
import 'package:travel_wrapped/presentation/features/country_story/pages/country_story_page.dart';
import 'package:travel_wrapped/presentation/features/edit_story/bloc/edit_story_cubit.dart';
import 'package:travel_wrapped/presentation/features/edit_story/pages/edit_story_page.dart';
import 'package:travel_wrapped/presentation/features/photo_viewer/bloc/photo_viewer_cubit.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/bloc/place_gallery_cubit.dart';
import 'package:travel_wrapped/presentation/features/place_gallery/pages/place_gallery_page.dart';
import 'package:travel_wrapped/presentation/features/photo_viewer/pages/photo_viewer_page.dart';
import 'package:travel_wrapped/presentation/features/home/bloc/home_cubit.dart';
import 'package:travel_wrapped/presentation/features/home/pages/home_page.dart';
import 'package:travel_wrapped/presentation/features/loading/bloc/loading_cubit.dart';
import 'package:travel_wrapped/presentation/features/loading/pages/loading_page.dart';
import 'package:travel_wrapped/presentation/features/permission/bloc/permission_cubit.dart';
import 'package:travel_wrapped/presentation/features/pick_home/bloc/pick_home_cubit.dart';
import 'package:travel_wrapped/presentation/features/recap/bloc/recap_cubit.dart';
import 'package:travel_wrapped/presentation/features/recap/pages/recap_page.dart';
import 'package:travel_wrapped/presentation/features/pick_home/pages/pick_home_page.dart';
import 'package:travel_wrapped/presentation/features/permission/pages/permission_page.dart';
import 'package:travel_wrapped/presentation/features/trip_map/bloc/trip_map_cubit.dart';
import 'package:travel_wrapped/presentation/features/trip_map/pages/trip_map_page.dart';
import 'package:travel_wrapped/presentation/features/welcome/pages/welcome_page.dart';
import 'package:travel_wrapped/presentation/features/your_countries/bloc/your_countries_cubit.dart';
import 'package:travel_wrapped/presentation/features/your_countries/pages/your_countries_page.dart';

/// App-wide [GoRouter].
final appRouter = GoRouter(
  initialLocation: AppRoutes.welcome,
  debugLogDiagnostics: kDebugMode,
  routes: [
    GoRoute(
      path: AppRoutes.welcome,
      builder: (context, state) => const WelcomePage(),
    ),
    GoRoute(
      path: AppRoutes.permission,
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<PermissionCubit>(),
        child: const PermissionPage(),
      ),
    ),
    GoRoute(
      path: AppRoutes.loading,
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<LoadingCubit>()..start(),
        child: const LoadingPage(),
      ),
    ),
    GoRoute(
      path: AppRoutes.yourCountries,
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<YourCountriesCubit>()..load(),
        child: const YourCountriesPage(),
      ),
    ),
    GoRoute(
      path: AppRoutes.pickHome,
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<PickHomeCubit>()..load(),
        child: const PickHomePage(),
      ),
    ),
    // Tabs switch in place, without a slide.
    GoRoute(
      path: AppRoutes.home,
      pageBuilder: (context, state) => NoTransitionPage(
        key: state.pageKey,
        child: BlocProvider(
          create: (_) => getIt<HomeCubit>()..load(),
          child: const HomePage(),
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.map,
      pageBuilder: (context, state) => NoTransitionPage(
        key: state.pageKey,
        child: BlocProvider(
          create: (_) => getIt<TripMapCubit>()..load(),
          child: const TripMapPage(),
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.countryStory,
      // See-through and faded so Home shows when the story is pulled down.
      pageBuilder: (context, state) {
        final code = state.pathParameters['code']!;
        return CustomTransitionPage(
          key: state.pageKey,
          opaque: false,
          transitionDuration: const Duration(
            milliseconds: AppSizes.storyFadeMs,
          ),
          reverseTransitionDuration: const Duration(
            milliseconds: AppSizes.storyFadeMs,
          ),
          transitionsBuilder: (_, animation, _, child) =>
              FadeTransition(opacity: animation, child: child),
          child: BlocProvider(
            create: (_) => getIt<CountryStoryCubit>()..load(code),
            child: CountryStoryPage(code: code),
          ),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.recap,
      // See-through and faded like the story, so Home shows on pull-down.
      pageBuilder: (context, state) => CustomTransitionPage(
        key: state.pageKey,
        opaque: false,
        transitionDuration: const Duration(milliseconds: AppSizes.storyFadeMs),
        reverseTransitionDuration: const Duration(
          milliseconds: AppSizes.storyFadeMs,
        ),
        transitionsBuilder: (_, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
        child: BlocProvider(
          create: (_) => getIt<RecapCubit>()..load(),
          child: const RecapPage(),
        ),
      ),
    ),
    GoRoute(
      path: AppRoutes.gallery,
      builder: (context, state) {
        final args = state.extra! as PlaceGalleryArgs;
        return BlocProvider(
          create: (_) => getIt<PlaceGalleryCubit>(param1: args)..loadPin(),
          child: PlaceGalleryPage(title: args.title, subtitle: args.subtitle),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.photos,
      // See-through and faded like the story, so the map shows on pull-down.
      pageBuilder: (context, state) {
        final args = state.extra! as PhotoViewerArgs;
        return CustomTransitionPage(
          key: state.pageKey,
          opaque: false,
          transitionDuration: const Duration(
            milliseconds: AppSizes.storyFadeMs,
          ),
          reverseTransitionDuration: const Duration(
            milliseconds: AppSizes.storyFadeMs,
          ),
          transitionsBuilder: (_, animation, _, child) =>
              FadeTransition(opacity: animation, child: child),
          child: BlocProvider(
            create: (_) => getIt<PhotoViewerCubit>(param1: args)..load(),
            child: PhotoViewerPage(title: args.title),
          ),
        );
      },
    ),
    GoRoute(
      path: AppRoutes.editStory,
      builder: (context, state) {
        final code = state.pathParameters['code']!;
        return BlocProvider(
          create: (_) => getIt<EditStoryCubit>()..load(code),
          child: EditStoryPage(code: code),
        );
      },
    ),
  ],
);
