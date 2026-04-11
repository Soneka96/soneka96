import 'package:dartz/dartz.dart';
import 'package:redux/redux.dart';
import 'package:soneka96/features/package_detail/domain/entities/package_detail.dart';
import 'package:soneka96/shared/error/failures.dart';
import '../../../../shared/state/app.state.dart';
import '../../domain/usecases/get_package_detail.dart';
import 'package_detail.actions.dart';

class PackageDetailMiddleware extends MiddlewareClass<AppState> {
  final GetPackageDetail getPackageDetail;

  PackageDetailMiddleware({required this.getPackageDetail});

  @override
  void call(Store<AppState> store, dynamic action, NextDispatcher next) {
    if (action is LoadPackageDetailAction) {
      _handleLoadPackageDetail(store, action);
    }
    next(action);
  }

  Future<void> _handleLoadPackageDetail(
      Store<AppState> store, LoadPackageDetailAction action) async {
    Either<Failure, PackageDetail> result = await getPackageDetail(
        GetPackageDetailParams(packageId: action.packageId));
    result.fold(
      (failure) => store.dispatch(
        LoadPackageDetailFailureAction(message: failure.message),
      ),
      (detail) => store.dispatch(
        LoadPackageDetailSuccessAction(packageDetail: detail),
      ),
    );
  }
}
