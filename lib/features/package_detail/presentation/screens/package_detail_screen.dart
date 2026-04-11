import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:soneka96/features/package_detail/domain/entities/package_detail.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../shared/navigation/app_routes.dart';
import '../../../../shared/state/app.state.dart';
import '../../../../shared/theme/color_palette.dart';
import '../../../../shared/widgets/badge_widget.dart';
import '../../../../shared/widgets/code_block.dart';
import '../state/package_detail.actions.dart';
import '../state/viewmodels/package_detail_viewmodel.dart';
import '../widgets/installation_section.dart';
import '../widgets/rule_detail_section.dart';
import '../widgets/rules_overview_table.dart';

class PackageDetailScreen extends StatelessWidget {
  final String packageId;

  const PackageDetailScreen({super.key, required this.packageId});

  Future<void> _launch(String url) async {
    Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return StoreConnector<AppState, PackageDetailViewModel>(
      converter: PackageDetailViewModel.fromStore,
      onInit: (store) => store.dispatch(
        LoadPackageDetailAction(packageId: packageId),
      ),
      builder: (context, vm) {
        if (vm.isLoading) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 120),
            child: Center(
              child: CircularProgressIndicator(
                color: ColorPalette.accent,
                strokeWidth: 2,
              ),
            ),
          );
        }

        if (vm.errorMessage != null) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 80),
            child: Center(
              child: Text(
                vm.errorMessage!,
                style: const TextStyle(color: ColorPalette.muted),
              ),
            ),
          );
        }

        PackageDetail? detail = vm.packageDetail;
        if (detail == null) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 80),
            child: Center(
              child: Text(
                'Package not found.',
                style: TextStyle(color: ColorPalette.muted),
              ),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 40),

            // Back link
            InkWell(
              onTap: () => context.go(AppRoutes.home),
              child: const Text(
                '← All packages',
                style: TextStyle(
                  color: ColorPalette.accent,
                  fontSize: 14,
                ),
              ),
            ),
            const SizedBox(height: 28),

            // Title row with badge
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  detail.name,
                  style: GoogleFonts.jetBrainsMono(
                    color: ColorPalette.text,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 12),
                BadgeWidget(
                  text: detail.version,
                  variant: BadgeVariant.stable,
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Subtitle
            Text(
              detail.description,
              style: const TextStyle(
                color: ColorPalette.muted,
                fontSize: 16,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 28),

            // Action buttons
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton(
                  onPressed: () => _launch(detail.pubDevUrl),
                  child: const Text('View on pub.dev'),
                ),
                OutlinedButton(
                  onPressed: () => _launch(detail.githubUrl),
                  child: const Text('GitHub'),
                ),
              ],
            ),
            const SizedBox(height: 56),

            // Divider section
            const Divider(color: ColorPalette.border),
            const SizedBox(height: 40),

            // Installation section
            const InstallationSection(),
            const SizedBox(height: 48),

            // Rules overview
            const Text(
              'Rules',
              style: TextStyle(
                color: ColorPalette.text,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            RulesOverviewTable(rules: detail.rules),
            const SizedBox(height: 48),

            // Configuring rules section
            const Text(
              'Configuring rules',
              style: TextStyle(
                color: ColorPalette.text,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'You can disable individual rules in your analysis_options.yaml:',
              style: TextStyle(
                color: ColorPalette.muted,
                fontSize: 14,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 12),
            const CodeBlock(
              code: 'analyzer:\n  plugins:\n    - enforced_lints\n\nenforced_lints:\n  rules:\n    no_final_local_variable: false',
            ),
            const SizedBox(height: 48),

            // Rule details
            const Text(
              'Rule details',
              style: TextStyle(
                color: ColorPalette.text,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            ...detail.rules.map(
              (rule) => Padding(
                padding: const EdgeInsets.only(bottom: 40),
                child: RuleDetailSection(rule: rule),
              ),
            ),

            const SizedBox(height: 80),
          ],
        );
      },
    );
  }
}
