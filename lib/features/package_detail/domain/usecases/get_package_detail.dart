import 'package:dartz/dartz.dart';
import '../../../../shared/error/failures.dart';
import '../../../../shared/usecase/usecase.dart';
import '../entities/package_detail.dart';
import '../repositories/i_package_detail_repository.dart';

class GetPackageDetailParams {
  final String packageId;
  const GetPackageDetailParams({required this.packageId});
}

class GetPackageDetail
    implements UseCase<PackageDetail, GetPackageDetailParams> {
  final IPackageDetailRepository repository;

  const GetPackageDetail({required this.repository});

  @override
  Future<Either<Failure, PackageDetail>> call(
      GetPackageDetailParams params) {
    return repository.getPackageDetail(params.packageId);
  }
}
