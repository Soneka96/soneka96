import 'package:dartz/dartz.dart';
import 'package:redux/redux.dart';
import 'package:soneka96/features/home/domain/entities/package_summary.dart';
import 'package:soneka96/shared/error/failures.dart';
import '../../../../shared/state/app.state.dart';
import '../../../../shared/usecase/usecase.dart';
import '../../domain/usecases/get_packages.dart';
import 'home.actions.dart';

class HomeMiddleware extends MiddlewareClass<AppState> {
  final GetPackages getPackages;

  HomeMiddleware({required this.getPackages});

  @override
  void call(Store<AppState> store, dynamic action, NextDispatcher next) {
    if (action is LoadPackagesAction) {
      _handleLoadPackages(store, action);
    }
    next(action);
  }

  Future<void> _handleLoadPackages(
      Store<AppState> store, LoadPackagesAction action) async {
    Either<Failure, List<PackageSummary>> result = await getPackages(const NoParams());
    result.fold(
      (failure) => store.dispatch(
        LoadPackagesFailureAction(message: failure.message),
      ),
      (packages) => store.dispatch(
        LoadPackagesSuccessAction(packages: packages),
      ),
    );
  }
}
