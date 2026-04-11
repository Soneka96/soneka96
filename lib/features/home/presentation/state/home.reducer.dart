import 'package:redux/redux.dart';
import 'home.state.dart';
import 'home.actions.dart';

HomeState _onLoadPackages(HomeState state, LoadPackagesAction action) {
  return state.copyWith(isLoading: true, clearError: true);
}

HomeState _onLoadPackagesSuccess(
    HomeState state, LoadPackagesSuccessAction action) {
  return state.copyWith(
    packages: action.packages,
    isLoading: false,
    clearError: true,
  );
}

HomeState _onLoadPackagesFailure(
    HomeState state, LoadPackagesFailureAction action) {
  return state.copyWith(isLoading: false, errorMessage: action.message);
}

final homeReducer = combineReducers<HomeState>([
  TypedReducer<HomeState, LoadPackagesAction>(_onLoadPackages).call,
  TypedReducer<HomeState, LoadPackagesSuccessAction>(_onLoadPackagesSuccess).call,
  TypedReducer<HomeState, LoadPackagesFailureAction>(_onLoadPackagesFailure).call,
]);
