import 'package:flutter/material.dart';
import '../../../../shared/theme/color_palette.dart';
import '../../../../shared/widgets/code_block.dart';
import '../../domain/entities/lint_rule.dart';
import 'quick_fixes_table.dart';

class RuleDetailSection extends StatelessWidget {
  final LintRule rule;

  const RuleDetailSection({super.key, required this.rule});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Rule name heading
        SelectableText(
          rule.name,
          style: const TextStyle(
            color: ColorPalette.text,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          rule.description,
          style: const TextStyle(
            color: ColorPalette.muted,
            fontSize: 14,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 24),

        // Bad examples
        const _SubHeading(title: 'Bad examples', color: Color(0xFFFF6B6B)),
        const SizedBox(height: 12),
        ...rule.badExamples.map(
          (ex) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: CodeBlock(code: ex, showCopy: false),
          ),
        ),
        const SizedBox(height: 20),

        // Good examples
        const _SubHeading(title: 'Good examples', color: ColorPalette.stable),
        const SizedBox(height: 12),
        ...rule.goodExamples.map(
          (ex) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: CodeBlock(code: ex, showCopy: false),
          ),
        ),
        const SizedBox(height: 20),

        // Quick fixes
        const _SubHeading(title: 'Quick fixes', color: ColorPalette.accent2),
        const SizedBox(height: 12),
        QuickFixesTable(quickFixes: rule.quickFixes),
      ],
    );
  }
}

class _SubHeading extends StatelessWidget {
  final String title;
  final Color color;

  const _SubHeading({required this.title, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 3,
          height: 16,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            color: color,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
