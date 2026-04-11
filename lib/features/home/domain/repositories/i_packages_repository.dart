import 'package:dartz/dartz.dart';
import '../../../../shared/error/failures.dart';
import '../entities/package_summary.dart';

abstract class IPackagesRepository {
  Future<Either<Failure, List<PackageSummary>>> getPackages();
}
