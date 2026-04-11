import 'package:get_it/get_it.dart';
import 'package:redux/redux.dart';
import 'features/home/home_injection_container.dart';
import 'features/home/presentation/state/home.middleware.dart';
import 'features/package_detail/package_detail_injection_container.dart';
import 'features/package_detail/presentation/state/package_detail.middleware.dart';
import 'shared/state/app.state.dart';
import 'shared/state/app.store.dart';

final sl = GetIt.instance;

void initInjectionContainer() {
  // Features
  initHome(sl);
  initPackageDetail(sl);

  // Store (depends on middleware registered above)
  sl.registerLazySingleton<Store<AppState>>(
    () => CreateStore.create(
      homeMiddleware: sl<HomeMiddleware>(),
      packageDetailMiddleware: sl<PackageDetailMiddleware>(),
    ),
  );
}
