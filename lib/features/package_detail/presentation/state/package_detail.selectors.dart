import '../../../../shared/state/app.state.dart';
import '../../domain/entities/package_detail.dart';
import 'package_detail.state.dart';

class PackageDetailSelectors {
  PackageDetailSelectors._();

  static PackageDetailState packageDetailStateSelector(AppState state) =>
      state.packageDetailState;

  static PackageDetail? packageDetailSelector(AppState state) =>
      state.packageDetailState.packageDetail;

  static bool isLoadingSelector(AppState state) =>
      state.packageDetailState.isLoading;

  static String? errorMessageSelector(AppState state) =>
      state.packageDetailState.errorMessage;
}
