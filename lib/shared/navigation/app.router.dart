import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'app_routes.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/package_detail/presentation/screens/package_detail_screen.dart';
import '../widgets/nav_scaffold.dart';

class AppRouter {
  AppRouter._();

  static Page<void> _fadePage(Widget child, GoRouterState state) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 350),
      reverseTransitionDuration: const Duration(milliseconds: 250),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeInOut),
          child: child,
        );
      },
    );
  }

  static final GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        pageBuilder: (context, state) => _fadePage(
          const NavScaffold(child: HomeScreen()),
          state,
        ),
      ),
      GoRoute(
        path: AppRoutes.packageDetail,
        pageBuilder: (context, state) {
          String packageId = state.pathParameters['packageId'] ?? '';
          return _fadePage(
            NavScaffold(child: PackageDetailScreen(packageId: packageId)),
            state,
          );
        },
      ),
    ],
  );
}
