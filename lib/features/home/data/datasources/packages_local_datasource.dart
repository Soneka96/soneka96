import '../models/package_summary_model.dart';

abstract class IPackagesLocalDataSource {
  Future<List<PackageSummaryModel>> getPackages();
}

class PackagesLocalDataSource implements IPackagesLocalDataSource {
  const PackagesLocalDataSource();

  @override
  Future<List<PackageSummaryModel>> getPackages() async {
    return const [
      PackageSummaryModel(
        id: 'enforced-lints',
        name: 'enforced_lints',
        version: '0.1.1',
        description:
            'Configurable Dart/Flutter lint rules enforced via the analyzer plugin API. Reports violations directly in your IDE with quick-fixes.',
        tags: ['analyzer plugin', 'linting', 'dart'],
        pubDevUrl: 'https://pub.dev/packages/enforced_lints',
        githubUrl: 'https://github.com/Izanagii9/enforced_lints',
      ),
    ];
  }
}
