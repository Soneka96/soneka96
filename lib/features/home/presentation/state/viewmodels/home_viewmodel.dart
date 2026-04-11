import 'package:redux/redux.dart';
import '../../../../../shared/state/app.state.dart';
import '../../../domain/entities/package_summary.dart';
import '../home.selectors.dart';

class HomeViewModel {
  final List<PackageSummary> packages;
  final bool isLoading;
  final String? errorMessage;

  const HomeViewModel({
    required this.packages,
    required this.isLoading,
    this.errorMessage,
  });

  factory HomeViewModel.fromStore(Store<AppState> store) {
    return HomeViewModel(
      packages: HomeSelectors.packagesSelector(store.state),
      isLoading: HomeSelectors.isLoadingSelector(store.state),
      errorMessage: HomeSelectors.errorMessageSelector(store.state),
    );
  }
}
