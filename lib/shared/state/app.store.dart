import 'package:redux/redux.dart';
import 'app.state.dart';
import 'app.reducer.dart';
import '../../features/home/presentation/state/home.middleware.dart';
import '../../features/package_detail/presentation/state/package_detail.middleware.dart';

class CreateStore {
  static Store<AppState> create({
    required HomeMiddleware homeMiddleware,
    required PackageDetailMiddleware packageDetailMiddleware,
  }) {
    return Store<AppState>(
      appReducer,
      initialState: AppState.initial(),
      middleware: [
        homeMiddleware.call,
        packageDetailMiddleware.call,
      ],
    );
  }
}
