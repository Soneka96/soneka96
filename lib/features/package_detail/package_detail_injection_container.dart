import 'package:get_it/get_it.dart';
import 'data/datasources/package_detail_local_datasource.dart';
import 'data/repositories/package_detail_repository.dart';
import 'domain/repositories/i_package_detail_repository.dart';
import 'domain/usecases/get_package_detail.dart';
import 'presentation/state/package_detail.middleware.dart';

void initPackageDetail(GetIt sl) {
  sl.registerLazySingleton<IPackageDetailLocalDataSource>(
    () => const PackageDetailLocalDataSource(),
  );

  sl.registerLazySingleton<IPackageDetailRepository>(
    () => PackageDetailRepository(dataSource: sl()),
  );

  sl.registerLazySingleton<GetPackageDetail>(
    () => GetPackageDetail(repository: sl()),
  );

  sl.registerLazySingleton<PackageDetailMiddleware>(
    () => PackageDetailMiddleware(getPackageDetail: sl()),
  );
}
