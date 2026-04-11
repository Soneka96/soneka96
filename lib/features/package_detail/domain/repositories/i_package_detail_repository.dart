import 'package:dartz/dartz.dart';
import '../../../../shared/error/failures.dart';
import '../entities/package_detail.dart';

abstract class IPackageDetailRepository {
  Future<Either<Failure, PackageDetail>> getPackageDetail(String packageId);
}
