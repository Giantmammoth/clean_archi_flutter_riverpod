import 'package:archi_flutter_riverpod/src/routing/app_route.dart';
import 'package:archi_flutter_riverpod/src/routing/route_names.dart';

class Routes {
  static AppRoute get initial => const AppRoute('/', '/', 'initial');

  static AppRoute get signIn => AppRoute(
    '/${RouteNames.signIn}',
    '${initial.location}${RouteNames.signIn}',
    RouteNames.signIn,
  );

  static AppRoute get forgotPassword => AppRoute(
    '/${RouteNames.signIn}/${RouteNames.forgotPassword}',
    '${initial.location}${RouteNames.signIn}/${RouteNames.forgotPassword}',
    RouteNames.forgotPassword,
  );

  static AppRoute get home => AppRoute(
    '/${RouteNames.home}',
    '${initial.location}${RouteNames.home}',
    RouteNames.home,
  );

  static AppRoute get history => AppRoute(
    '/${RouteNames.history}',
    '${initial.location}${RouteNames.history}',
    RouteNames.history,
  );

  static AppRoute get setting => AppRoute(
    '/${RouteNames.setting}',
    '${initial.location}${RouteNames.setting}',
    RouteNames.setting,
  );
}
