import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:redux/redux.dart';
import 'injection_container.dart';
import 'l10n/app_localizations.dart';
import 'shared/navigation/app.router.dart';
import 'shared/state/app.state.dart';
import 'shared/theme/app_theme.dart';

void main() {
  // Fonts are bundled as local assets — disable runtime fetching so
  // google_fonts uses the bundled TTFs instead of fetching from the CDN,
  // which eliminates the system-font flash on first render and reload.
  GoogleFonts.config.allowRuntimeFetching = false;

  initInjectionContainer();
  runApp(
    StoreProvider<AppState>(
      store: sl<Store<AppState>>(),
      child: const Soneka96App(),
    ),
  );
}

class Soneka96App extends StatelessWidget {
  const Soneka96App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'soneka96',
      theme: AppTheme.darkTheme(),
      routerConfig: AppRouter.goRouter,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}
