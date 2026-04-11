import '../../../../shared/state/app.state.dart';
import '../../domain/entities/package_summary.dart';
import 'home.state.dart';

class HomeSelectors {
  HomeSelectors._();

  static HomeState homeStateSelector(AppState state) => state.homeState;

  static List<PackageSummary> packagesSelector(AppState state) =>
      state.homeState.packages;

  static bool isLoadingSelector(AppState state) => state.homeState.isLoading;

  static String? errorMessageSelector(AppState state) =>
      state.homeState.errorMessage;
}
