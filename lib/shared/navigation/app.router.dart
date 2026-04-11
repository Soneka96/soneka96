import 'package:go_router/go_router.dart';
import 'app_routes.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/package_detail/presentation/screens/package_detail_screen.dart';
import '../widgets/nav_scaffold.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const NavScaffold(
          child: HomeScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.packageDetail,
        builder: (context, state) {
          final packageId = state.pathParameters['packageId'] ?? '';
          return NavScaffold(
            child: PackageDetailScreen(packageId: packageId),
          );
        },
      ),
    ],
  );
}
