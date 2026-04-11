import 'package:dartz/dartz.dart';
import 'package:soneka96/features/package_detail/data/models/package_detail_model.dart';
import '../../../../shared/error/failures.dart';
import '../../domain/entities/package_detail.dart';
import '../../domain/repositories/i_package_detail_repository.dart';
import '../datasources/package_detail_local_datasource.dart';

class PackageDetailRepository implements IPackageDetailRepository {
  final IPackageDetailLocalDataSource dataSource;

  const PackageDetailRepository({required this.dataSource});

  @override
  Future<Either<Failure, PackageDetail>> getPackageDetail(
      String packageId) async {
    try {
      PackageDetailModel? model = await dataSource.getPackageDetail(packageId);
      if (model == null) {
        return const Left(NotFoundFailure());
      }
      return Right(model.toEntity());
    } catch (e) {
      return const Left(UnknownFailure());
    }
  }
}
