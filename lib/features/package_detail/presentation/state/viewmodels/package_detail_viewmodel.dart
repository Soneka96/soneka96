import 'package:redux/redux.dart';
import '../../../../../shared/state/app.state.dart';
import '../../../domain/entities/package_detail.dart';
import '../package_detail.selectors.dart';

class PackageDetailViewModel {
  final PackageDetail? packageDetail;
  final bool isLoading;
  final String? errorMessage;

  const PackageDetailViewModel({
    required this.packageDetail,
    required this.isLoading,
    this.errorMessage,
  });

  factory PackageDetailViewModel.fromStore(Store<AppState> store) {
    return PackageDetailViewModel(
      packageDetail: PackageDetailSelectors.packageDetailSelector(store.state),
      isLoading: PackageDetailSelectors.isLoadingSelector(store.state),
      errorMessage:
          PackageDetailSelectors.errorMessageSelector(store.state),
    );
  }
}
