import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:soneka96/features/package_detail/domain/entities/package_detail.dart';
import 'package:soneka96/l10n/app_localizations.dart';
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
        AppLocalizations l10n = AppLocalizations.of(context)!;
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
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 80),
            child: Center(
              child: Text(l10n.errorNotFound,
                  style: const TextStyle(color: ColorPalette.muted)),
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
    AppLocalizations l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 40),

        // ── Back link ─────────────────────────────────────────────────────────
        InkWell(
          onTap: () => context.go(AppRoutes.home),
          child: Text(l10n.backAllProjects,
              style: const TextStyle(color: ColorPalette.accent, fontSize: 14)),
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
                child: Text(l10n.buttonViewOnPubDev),
              ),
            OutlinedButton(
              onPressed: () => onLaunch(detail.githubUrl),
              child: Text(l10n.buttonGitHub),
            ),
          ],
        ),
        const SizedBox(height: 56),
        const Divider(color: ColorPalette.border),
        const SizedBox(height: 40),

        // ── Live at (projects with externalUrl) ──────────────────────────────
        if (detail.siteUrl != null) ...[
          _LiveAtCard(url: detail.siteUrl!, onLaunch: onLaunch),
          const SizedBox(height: 48),
        ],

        // ── Highlights (projects) ─────────────────────────────────────────────
        if (detail.highlights.isNotEmpty) ...[
          _SectionTitle(l10n.sectionHighlights),
          const SizedBox(height: 16),
          ...detail.highlights.map((h) => _HighlightCard(text: h)),
          const SizedBox(height: 48),
        ],

        // ── Tech stack (projects) ─────────────────────────────────────────────
        if (detail.techStack.isNotEmpty) ...[
          _SectionTitle(l10n.sectionTechStack),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: detail.techStack
                .map((tech) => _TechChip(label: tech))
                .toList(),
          ),
          const SizedBox(height: 48),
        ],

        // ── Deployment pipeline (projects) ────────────────────────────────────
        if (detail.deploySteps.isNotEmpty) ...[
          _SectionTitle(l10n.sectionDeploymentPipeline),
          const SizedBox(height: 20),
          _DeployPipeline(steps: detail.deploySteps),
          const SizedBox(height: 48),
        ],

        // ── Installation (packages) ───────────────────────────────────────────
        if (detail.rules.isNotEmpty) ...[
          const InstallationSection(),
          const SizedBox(height: 48),

          _SectionTitle(l10n.sectionRules),
          const SizedBox(height: 16),
          RulesOverviewTable(rules: detail.rules),
          const SizedBox(height: 48),

          _SectionTitle(l10n.sectionConfiguringRules),
          const SizedBox(height: 12),
          Text(
            l10n.configuringRulesDescription,
            style: const TextStyle(
                color: ColorPalette.muted, fontSize: 14, height: 1.6),
          ),
          const SizedBox(height: 12),
          const CodeBlock(
            code:
                'analyzer:\n  plugins:\n    - enforced_lints\n\nenforced_lints:\n  rules:\n    no_final_local_variable: false',
          ),
          const SizedBox(height: 48),

          _SectionTitle(l10n.sectionRuleDetails),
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

// ─── Live at card ──────────────────────────────────────────────────────────────

class _LiveAtCard extends StatefulWidget {
  final String url;
  final Future<void> Function(String) onLaunch;
  const _LiveAtCard({required this.url, required this.onLaunch});

  @override
  State<_LiveAtCard> createState() => _LiveAtCardState();
}

class _LiveAtCardState extends State<_LiveAtCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    AppLocalizations l10n = AppLocalizations.of(context)!;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => widget.onLaunch(widget.url),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: ColorPalette.bgCard,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: _hovered
                  ? ColorPalette.accent.withValues(alpha: 0.6)
                  : ColorPalette.border,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: ColorPalette.stable,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                l10n.liveAt,
                style: const TextStyle(color: ColorPalette.muted, fontSize: 13),
              ),
              const SizedBox(width: 8),
              Text(
                widget.url,
                style: TextStyle(
                  color: _hovered ? ColorPalette.accent2 : ColorPalette.accent,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              const Text('↗',
                  style: TextStyle(color: ColorPalette.muted, fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}

// ─── Highlight card ────────────────────────────────────────────────────────────

class _HighlightCard extends StatelessWidget {
  final String text;
  const _HighlightCard({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Container(
        decoration: BoxDecoration(
          color: ColorPalette.bgCard,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: ColorPalette.border),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // left accent bar
            Container(
              width: 3,
              decoration: const BoxDecoration(
                color: ColorPalette.accent,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(8),
                  bottomLeft: Radius.circular(8),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Text(
                  text,
                  style: const TextStyle(
                    color: ColorPalette.text,
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Tech chip ─────────────────────────────────────────────────────────────────

class _TechChip extends StatefulWidget {
  final String label;
  const _TechChip({required this.label});

  @override
  State<_TechChip> createState() => _TechChipState();
}

class _TechChipState extends State<_TechChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: _hovered
              ? ColorPalette.accent.withValues(alpha: 0.12)
              : ColorPalette.bgCode,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: _hovered ? ColorPalette.accent : ColorPalette.border,
          ),
        ),
        child: Text(
          widget.label,
          style: GoogleFonts.jetBrainsMono(
            color: _hovered ? ColorPalette.accent2 : ColorPalette.muted,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

// ─── Deployment pipeline ───────────────────────────────────────────────────────

class _DeployPipeline extends StatelessWidget {
  final List<String> steps;
  const _DeployPipeline({required this.steps});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: ColorPalette.bgCard,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: ColorPalette.border),
      ),
      child: Wrap(
        spacing: 0,
        runSpacing: 12,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          for (int i = 0; i < steps.length; i++) ...[
            _PipelineStep(label: steps[i], isLast: i == steps.length - 1),
            if (i < steps.length - 1)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Text('→',
                    style: TextStyle(
                        color: ColorPalette.accent,
                        fontSize: 16,
                        fontWeight: FontWeight.bold)),
              ),
          ],
        ],
      ),
    );
  }
}

class _PipelineStep extends StatelessWidget {
  final String label;
  final bool isLast;
  const _PipelineStep({required this.label, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: isLast
            ? ColorPalette.accent.withValues(alpha: 0.15)
            : ColorPalette.bgCode,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: isLast ? ColorPalette.accent : ColorPalette.border,
        ),
      ),
      child: Text(
        label,
        style: GoogleFonts.jetBrainsMono(
          color: isLast ? ColorPalette.accent2 : ColorPalette.text,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
