import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:redux/redux.dart';
import 'injection_container.dart';
import 'shared/navigation/app.router.dart';
import 'shared/state/app.state.dart';
import 'shared/theme/app_theme.dart';

void main() {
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
    );
  }
}
