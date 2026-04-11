import 'app.state.dart';
import '../../features/home/presentation/state/home.reducer.dart';
import '../../features/package_detail/presentation/state/package_detail.reducer.dart';

AppState appReducer(AppState state, dynamic action) {
  return AppState(
    homeState: homeReducer(state.homeState, action),
    packageDetailState: packageDetailReducer(state.packageDetailState, action),
  );
}
