import '../models/lint_rule_model.dart';
import '../models/package_detail_model.dart';
import '../models/quick_fix_model.dart';

abstract class IPackageDetailLocalDataSource {
  Future<PackageDetailModel?> getPackageDetail(String packageId);
}

class PackageDetailLocalDataSource implements IPackageDetailLocalDataSource {
  const PackageDetailLocalDataSource();

  @override
  Future<PackageDetailModel?> getPackageDetail(String packageId) async {
    if (packageId == 'soneka96-website') {
      return const PackageDetailModel(
        id: 'soneka96-website',
        name: 'soneka96.com',
        version: 'live',
        description:
            'A personal space for side projects — built with Flutter Web and automatically deployed to Cloudflare Workers on every push to main.',
        githubUrl: 'https://github.com/Soneka96/soneka96',
        siteUrl: 'https://soneka96.com',
        deploySteps: [
          'Push to main',
          'GitHub Actions',
          'flutter build web',
          'wrangler deploy',
          'soneka96.com',
        ],
        highlights: [
          'Built entirely with Flutter Web — one codebase, runs in the browser',
          'Clean architecture with feature-first folder structure',
          'Redux for state management with TypedReducers and middleware',
          'go_router for declarative URL-based navigation with fade transitions',
          'GetIt service locator with per-feature injection containers',
          'Fonts bundled as local assets — no CDN flash on load',
          'Automatically deployed to Cloudflare Workers via GitHub Actions on every push to main',
        ],
        techStack: [
          'Flutter Web',
          'Redux + flutter_redux',
          'go_router',
          'GetIt',
          'dartz (Either)',
          'Cloudflare Workers',
          'GitHub Actions',
        ],
      );
    }

    if (packageId == 'enforced-lints') {
      return const PackageDetailModel(
        id: 'enforced-lints',
        name: 'enforced_lints',
        version: '0.1.1',
        description:
            'Configurable Dart/Flutter lint rules enforced via the analyzer plugin API. Violations appear directly in your IDE as you type, with quick-fixes available.',
        pubDevUrl: 'https://pub.dev/packages/enforced_lints',
        githubUrl: 'https://github.com/Soneka96/enforced_lints',
        rules: [
          LintRuleModel(
            name: 'no_final_local_variable',
            anchorId: 'no_final_local_variable',
            description:
                'Local variables must use explicit, non-final types. Bans final and var.',
            badExamples: [
              'final int count = 0;',
              "var name = 'Alice';",
              'final items = <String>[];',
            ],
            goodExamples: [
              'int count = 0;',
              "String name = 'Alice';",
              'List<String> items = [];',
            ],
            quickFixes: [
              QuickFixModel(
                violation: 'final int x = 5',
                fix: 'Removes final → int x = 5',
              ),
              QuickFixModel(
                violation: 'var x = 5',
                fix: 'Replaces var with inferred type → int x = 5',
              ),
              QuickFixModel(
                violation: 'var x',
                fix: 'No fix — type resolves to dynamic',
              ),
            ],
          ),
        ],
      );
    }
    return null;
  }
}
