import 'package:redux/redux.dart';
import 'package_detail.state.dart';
import 'package_detail.actions.dart';

PackageDetailState _onLoadPackageDetail(
    PackageDetailState state, LoadPackageDetailAction action) {
  return state.copyWith(isLoading: true, clearError: true);
}

PackageDetailState _onLoadPackageDetailSuccess(
    PackageDetailState state, LoadPackageDetailSuccessAction action) {
  return state.copyWith(
    packageDetail: action.packageDetail,
    isLoading: false,
    clearError: true,
  );
}

PackageDetailState _onLoadPackageDetailFailure(
    PackageDetailState state, LoadPackageDetailFailureAction action) {
  return state.copyWith(isLoading: false, errorMessage: action.message);
}

final packageDetailReducer = combineReducers<PackageDetailState>([
  TypedReducer<PackageDetailState, LoadPackageDetailAction>(
      _onLoadPackageDetail).call,
  TypedReducer<PackageDetailState, LoadPackageDetailSuccessAction>(
      _onLoadPackageDetailSuccess).call,
  TypedReducer<PackageDetailState, LoadPackageDetailFailureAction>(
      _onLoadPackageDetailFailure).call,
]);
