import 'package:dartz/dartz.dart';
import '../../../../shared/error/failures.dart';
import '../../../../shared/usecase/usecase.dart';
import '../entities/package_summary.dart';
import '../repositories/i_packages_repository.dart';

class GetPackages implements UseCase<List<PackageSummary>, NoParams> {
  final IPackagesRepository repository;

  const GetPackages({required this.repository});

  @override
  Future<Either<Failure, List<PackageSummary>>> call(NoParams params) {
    return repository.getPackages();
  }
}
