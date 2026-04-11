import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:soneka96/l10n/app_localizations.dart';
import '../../../../shared/theme/color_palette.dart';
import '../../../../shared/widgets/badge_widget.dart';
import '../../domain/entities/lint_rule.dart';

class RulesOverviewTable extends StatelessWidget {
  final List<LintRule> rules;

  const RulesOverviewTable({super.key, required this.rules});

  @override
  Widget build(BuildContext context) {
    AppLocalizations l10n = AppLocalizations.of(context)!;
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: ColorPalette.border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              color: ColorPalette.bgCode,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(7),
                topRight: Radius.circular(7),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    l10n.tableColumnRule,
                    style: GoogleFonts.jetBrainsMono(
                      color: ColorPalette.muted,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Expanded(
                  flex: 4,
                  child: Text(
                    l10n.tableColumnDescription,
                    style: GoogleFonts.jetBrainsMono(
                      color: ColorPalette.muted,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Text(
                  l10n.tableColumnStatus,
                  style: GoogleFonts.jetBrainsMono(
                    color: ColorPalette.muted,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: ColorPalette.border),
          // Rows
          ...rules.asMap().entries.map((entry) {
            bool isLast = entry.key == rules.length - 1;
            LintRule rule = entry.value;
            return Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          rule.name,
                          style: GoogleFonts.jetBrainsMono(
                            color: ColorPalette.accent2,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 4,
                        child: Text(
                          rule.description,
                          style: const TextStyle(
                            color: ColorPalette.muted,
                            fontSize: 13,
                            height: 1.5,
                          ),
                        ),
                      ),
                      BadgeWidget(
                        text: l10n.statusAvailable,
                        variant: BadgeVariant.stable,
                      ),
                    ],
                  ),
                ),
                if (!isLast)
                  const Divider(height: 1, color: ColorPalette.border),
              ],
            );
          }),
        ],
      ),
    );
  }
}
