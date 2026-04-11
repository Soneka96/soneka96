import 'package:flutter/material.dart';
import 'package:soneka96/l10n/app_localizations.dart';
import '../../../../shared/theme/color_palette.dart';
import '../../../../shared/widgets/code_block.dart';

class InstallationSection extends StatelessWidget {
  const InstallationSection({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeading(title: l10n.sectionInstallation),
        const SizedBox(height: 20),
        // Step 1
        _StepLabel(step: '1', label: l10n.installStep1),
        const SizedBox(height: 10),
        const CodeBlock(
          code: 'dev_dependencies:\n  enforced_lints: ^0.1.1',
        ),
        const SizedBox(height: 20),
        // Step 2
        _StepLabel(step: '2', label: l10n.installStep2),
        const SizedBox(height: 10),
        const CodeBlock(
          code: 'analyzer:\n  plugins:\n    - enforced_lints',
        ),
        const SizedBox(height: 20),
        // Step 3
        _StepLabel(step: '3', label: l10n.installStep3),
        const SizedBox(height: 10),
        const CodeBlock(
          code: 'dart pub get',
          showCopy: true,
        ),
        const SizedBox(height: 8),
        Text(
          l10n.installStep3Note,
          style: const TextStyle(color: ColorPalette.muted, fontSize: 13, height: 1.5),
        ),
      ],
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final String title;
  const _SectionHeading({required this.title});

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

class _StepLabel extends StatelessWidget {
  final String step;
  final String label;
  const _StepLabel({required this.step, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 22,
          height: 22,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: ColorPalette.accent,
            shape: BoxShape.circle,
          ),
          child: Text(
            step,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            color: ColorPalette.text,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
