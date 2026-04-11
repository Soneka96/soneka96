import 'package:dartz/dartz.dart';
import '../../../../shared/error/failures.dart';
import '../../domain/entities/package_summary.dart';
import '../../domain/repositories/i_packages_repository.dart';
import '../datasources/packages_local_datasource.dart';

class PackagesRepository implements IPackagesRepository {
  final IPackagesLocalDataSource dataSource;

  const PackagesRepository({required this.dataSource});

  @override
  Future<Either<Failure, List<PackageSummary>>> getPackages() async {
    try {
      final models = await dataSource.getPackages();
      return Right(models.map((m) => m.toEntity()).toList());
    } catch (e) {
      return const Left(UnknownFailure());
    }
  }
}
