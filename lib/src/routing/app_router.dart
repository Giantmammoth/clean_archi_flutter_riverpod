import 'package:archi_flutter_riverpod/src/presentation/view/authentication/forgot_password/forgot_password.view.dart';
import 'package:archi_flutter_riverpod/src/presentation/view/authentication/sign_in/sign_in.view.dart';
import 'package:archi_flutter_riverpod/src/presentation/view/history/history.view.dart';
import 'package:archi_flutter_riverpod/src/presentation/view/home/home.view.dart';
import 'package:archi_flutter_riverpod/src/presentation/view/setting/setting.view.dart';
import 'package:archi_flutter_riverpod/src/routing/app_scaffold/app_scaffold_with_nested_navigation_bar.dart';
import 'package:archi_flutter_riverpod/src/routing/go_router_refresh_stream.dart';
import 'package:archi_flutter_riverpod/src/routing/route_names.dart';
import 'package:archi_flutter_riverpod/src/routing/routes.dart';
import 'package:archi_flutter_riverpod/src/services/technical/app_shared_preferences.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'app_router.g.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorHomeKey = GlobalKey<NavigatorState>(debugLabel: 'home');
final _shellNavigatorHistoryKey = GlobalKey<NavigatorState>(
  debugLabel: 'history',
);
final _shellNavigatorProfileKey = GlobalKey<NavigatorState>(
  debugLabel: 'profile',
);


@riverpod
GoRouter appRouter(Ref ref) {
  // Surveiller appSharedPreferencesProvider pour reconstruire le router quand il change
  final appSharedPrefsAsync = ref.watch(appSharedPreferencesProvider);
  
  // Obtenir le stream d'authentification depuis AppSharedPreferences
  // appSharedPrefsAsync est un AsyncValue<AppSharedPreferences>, donc on doit extraire
  // l'instance AppSharedPreferences avec .when() ou .requireValue avant d'appeler .authStateChanges()
  final authStateStream = appSharedPrefsAsync.when(
    data: (prefs) => prefs.authStateChanges(),
    loading: () => Stream<String?>.value(null),
    error: (_, __) => Stream<String?>.value(null),
  );
  
  // Utiliser GoRouterRefreshStream pour déclencher un refresh du router
  // quand l'état d'authentification change
  final refreshStream = GoRouterRefreshStream<String?>(authStateStream);

  return GoRouter(
    initialLocation: Routes.initial.location,
    debugLogDiagnostics: kDebugMode,
    navigatorKey: _rootNavigatorKey,
    refreshListenable: refreshStream,
    redirect: (context, state) async {
      // Lire depuis le provider (qui garde la même instance mais lit depuis SharedPreferences)
      // AppSharedPreferences.isAuthenticated lit directement depuis SharedPreferences
      // donc même si le provider garde la même instance, la valeur sera à jour
      final appSharedPrefs = await ref.read(appSharedPreferencesProvider.future);
     
      final isAuthenticated = appSharedPrefs.isAuthenticated;
      final currentLocation = state.uri.toString();
      
      // Si l'utilisateur est sur la page de connexion et qu'il est authentifié, rediriger vers home
      if (isAuthenticated && currentLocation == Routes.signIn.location) {
        return Routes.home.location;
      }
      
      // Si l'utilisateur n'est pas authentifié et n'est pas sur la page de connexion, rediriger vers signIn
      if (!isAuthenticated && currentLocation != Routes.signIn.location && currentLocation != Routes.forgotPassword.location) {
        return Routes.signIn.location;
      }
      
      return null;
    },
    routes: [
      GoRoute(
        path: Routes.initial.path,
        name: Routes.initial.name,
        redirect: (_, _) => Routes.home.location,
      ),
      GoRoute(
        path: Routes.signIn.path,
        name: Routes.signIn.name,
        builder: (_, _) => const SignInView(),
        routes: [
          GoRoute(
            path: RouteNames.forgotPassword,
            name: Routes.forgotPassword.name,
            builder: (_, _) => const ForgotPasswordView(),
          ),
        ],
      ),

      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return AppScaffoldWithNestedNavigationBar(
            navigationShell: navigationShell,
          );
        },
        branches: [
          // Branche Home
          StatefulShellBranch(
            navigatorKey: _shellNavigatorHomeKey,
            routes: [
              GoRoute(
                path: Routes.home.path,
                builder: (_, _) => const HomeView(),
                name: Routes.home.name,
              ),
            ],
          ),
          // Branche History
          StatefulShellBranch(
            navigatorKey: _shellNavigatorHistoryKey,
            routes: [
              GoRoute(
                path: Routes.history.path,
                builder: (_, _) => const HistoryView(),
                name: Routes.history.name,
              ),
            ],
          ),
          // Branche Profile
          StatefulShellBranch(
            navigatorKey: _shellNavigatorProfileKey,
            routes: [
              GoRoute(
                path: Routes.setting.path,
                builder: (_, _) => const SettingView(),
                name: Routes.setting.name,
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
