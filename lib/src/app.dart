import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:archi_flutter_riverpod/src/common/theme/data/theme_data.dart';
import 'package:archi_flutter_riverpod/src/localization/app_localizations_bootstrap.dart';
import 'package:archi_flutter_riverpod/src/localization/arb/app_localizations.dart';
import 'package:archi_flutter_riverpod/src/localization/localization.dart';
import 'package:archi_flutter_riverpod/src/routing/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class App extends ConsumerWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appRouter = ref.watch(appRouterProvider);

    return MaterialApp.router(
      routerConfig: appRouter,
      theme: lightTheme,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      localeListResolutionCallback: (locales, _) =>
          localeListResolutionCallback(locales?.lock).associatedLocale,
      restorationScopeId: 'app',
      onGenerateTitle: (context) => context.l10n.appTitle,
    );
  }
}
