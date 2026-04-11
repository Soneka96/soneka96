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
      onInit: (store) =>
          store.dispatch(LoadPackageDetailAction(packageId: packageId)),
      builder: (context, vm) {
        if (vm.isLoading) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 120),
            child: Center(
              child: CircularProgressIndicator(
                  color: ColorPalette.accent, strokeWidth: 2),
            ),
          );
        }
        if (vm.errorMessage != null) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 80),
            child: Center(
              child: Text(vm.errorMessage!,
                  style: const TextStyle(color: ColorPalette.muted)),
            ),
          );
        }
        PackageDetail? detail = vm.packageDetail;
        if (detail == null) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 80),
            child: Center(
              child: Text('Not found.',
                  style: TextStyle(color: ColorPalette.muted)),
            ),
          );
        }

        return _DetailBody(detail: detail, onLaunch: _launch);
      },
    );
  }
}

// ─── Single reusable body — renders only sections that have data ───────────────

class _DetailBody extends StatelessWidget {
  final PackageDetail detail;
  final Future<void> Function(String) onLaunch;

  const _DetailBody({required this.detail, required this.onLaunch});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 40),

        // ── Back link ─────────────────────────────────────────────────────────
        InkWell(
          onTap: () => context.go(AppRoutes.home),
          child: const Text('← All projects',
              style: TextStyle(color: ColorPalette.accent, fontSize: 14)),
        ),
        const SizedBox(height: 28),

        // ── Title + badge ─────────────────────────────────────────────────────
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
              variant: detail.version == 'live'
                  ? BadgeVariant.beta
                  : BadgeVariant.stable,
            ),
          ],
        ),
        const SizedBox(height: 14),

        // ── Description ───────────────────────────────────────────────────────
        Text(
          detail.description,
          style: const TextStyle(
              color: ColorPalette.muted, fontSize: 16, height: 1.6),
        ),
        const SizedBox(height: 28),

        // ── Action buttons ────────────────────────────────────────────────────
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            if (detail.pubDevUrl != null)
              ElevatedButton(
                onPressed: () => onLaunch(detail.pubDevUrl!),
                child: const Text('View on pub.dev'),
              ),
            OutlinedButton(
              onPressed: () => onLaunch(detail.githubUrl),
              child: const Text('GitHub'),
            ),
          ],
        ),
        const SizedBox(height: 56),
        const Divider(color: ColorPalette.border),
        const SizedBox(height: 40),

        // ── Highlights (projects) ─────────────────────────────────────────────
        if (detail.highlights.isNotEmpty) ...[
          const _SectionTitle('Highlights'),
          const SizedBox(height: 16),
          ...detail.highlights.map(
            (h) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('→  ',
                      style: TextStyle(
                          color: ColorPalette.accent, fontSize: 14, height: 1.6)),
                  Expanded(
                    child: Text(h,
                        style: const TextStyle(
                            color: ColorPalette.muted,
                            fontSize: 14,
                            height: 1.6)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 48),
        ],

        // ── Tech stack (projects) ─────────────────────────────────────────────
        if (detail.techStack.isNotEmpty) ...[
          const _SectionTitle('Tech stack'),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: detail.techStack
                .map(
                  (tech) => Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: ColorPalette.bgCode,
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: ColorPalette.border),
                    ),
                    child: Text(
                      tech,
                      style: GoogleFonts.jetBrainsMono(
                          color: ColorPalette.accent2, fontSize: 13),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 48),
        ],

        // ── Installation (packages) ───────────────────────────────────────────
        if (detail.rules.isNotEmpty) ...[
          const InstallationSection(),
          const SizedBox(height: 48),

          const _SectionTitle('Rules'),
          const SizedBox(height: 16),
          RulesOverviewTable(rules: detail.rules),
          const SizedBox(height: 48),

          const _SectionTitle('Configuring rules'),
          const SizedBox(height: 12),
          const Text(
            'You can disable individual rules in your analysis_options.yaml:',
            style: TextStyle(
                color: ColorPalette.muted, fontSize: 14, height: 1.6),
          ),
          const SizedBox(height: 12),
          const CodeBlock(
            code:
                'analyzer:\n  plugins:\n    - enforced_lints\n\nenforced_lints:\n  rules:\n    no_final_local_variable: false',
          ),
          const SizedBox(height: 48),

          const _SectionTitle('Rule details'),
          const SizedBox(height: 24),
          ...detail.rules.map(
            (rule) => Padding(
              padding: const EdgeInsets.only(bottom: 40),
              child: RuleDetailSection(rule: rule),
            ),
          ),
        ],

        const SizedBox(height: 80),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: ColorPalette.text,
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
