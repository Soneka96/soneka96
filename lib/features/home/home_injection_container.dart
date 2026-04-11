import 'package:get_it/get_it.dart';
import 'data/datasources/packages_local_datasource.dart';
import 'data/repositories/packages_repository.dart';
import 'domain/repositories/i_packages_repository.dart';
import 'domain/usecases/get_packages.dart';
import 'presentation/state/home.middleware.dart';

void initHome(GetIt sl) {
  sl.registerLazySingleton<IPackagesLocalDataSource>(
    () => const PackagesLocalDataSource(),
  );

  sl.registerLazySingleton<IPackagesRepository>(
    () => PackagesRepository(dataSource: sl()),
  );

  sl.registerLazySingleton<GetPackages>(
    () => GetPackages(repository: sl()),
  );

  sl.registerLazySingleton<HomeMiddleware>(
    () => HomeMiddleware(getPackages: sl()),
  );
}
