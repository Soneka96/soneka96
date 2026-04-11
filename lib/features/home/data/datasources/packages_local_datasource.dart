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
        id: 'soneka96-website',
        name: 'soneka96.com',
        version: 'live',
        description:
            'This website — built with Flutter Web, clean architecture, Redux, and go_router. Automatically deployed to Cloudflare Workers via GitHub Actions on every push to main.',
        tags: ['flutter web', 'cloudflare', 'auto-deploy'],
        githubUrl: 'https://github.com/Soneka96/soneka96',
        externalUrl: 'https://soneka96.com',
        hasDetailPage: false,
      ),
      PackageSummaryModel(
        id: 'enforced-lints',
        name: 'enforced_lints',
        version: '0.1.1',
        description:
            'Configurable Dart/Flutter lint rules enforced via the analyzer plugin API. Reports violations directly in your IDE with quick-fixes.',
        tags: ['analyzer plugin', 'linting', 'dart'],
        pubDevUrl: 'https://pub.dev/packages/enforced_lints',
        githubUrl: 'https://github.com/Soneka96/enforced_lints',
      ),
    ];
  }
}
