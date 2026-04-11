import 'package:flutter/material.dart';
import '../../../../shared/theme/color_palette.dart';
import '../../../../shared/widgets/code_block.dart';

class InstallationSection extends StatelessWidget {
  const InstallationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionHeading(title: 'Installation'),
        SizedBox(height: 20),
        // Step 1
        _StepLabel(step: '1', label: 'Add to pubspec.yaml'),
        SizedBox(height: 10),
        CodeBlock(
          code: 'dev_dependencies:\n  enforced_lints: ^0.1.1',
        ),
        SizedBox(height: 20),
        // Step 2
        _StepLabel(step: '2', label: 'Enable in analysis_options.yaml'),
        SizedBox(height: 10),
        CodeBlock(
          code: 'analyzer:\n  plugins:\n    - enforced_lints',
        ),
        SizedBox(height: 20),
        // Step 3
        _StepLabel(step: '3', label: 'Install and restart IDE'),
        SizedBox(height: 10),
        CodeBlock(
          code: 'dart pub get',
          showCopy: true,
        ),
        SizedBox(height: 8),
        Text(
          'Then restart your IDE or analysis server to activate the plugin.',
          style: TextStyle(color: ColorPalette.muted, fontSize: 13, height: 1.5),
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
