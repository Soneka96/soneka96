import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:soneka96/l10n/app_localizations.dart';
import '../../../../shared/theme/color_palette.dart';
import '../../domain/entities/quick_fix.dart';

class QuickFixesTable extends StatelessWidget {
  final List<QuickFix> quickFixes;

  const QuickFixesTable({super.key, required this.quickFixes});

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
                  child: Text(
                    l10n.tableColumnViolation,
                    style: GoogleFonts.jetBrainsMono(
                      color: ColorPalette.muted,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    l10n.tableColumnFixApplied,
                    style: GoogleFonts.jetBrainsMono(
                      color: ColorPalette.muted,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: ColorPalette.border),
          // Rows
          ...quickFixes.asMap().entries.map((entry) {
            bool isLast = entry.key == quickFixes.length - 1;
            QuickFix qf = entry.value;
            return Column(
              children: [
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          qf.violation,
                          style: GoogleFonts.jetBrainsMono(
                            color: ColorPalette.text,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          qf.fix,
                          style: const TextStyle(
                            color: ColorPalette.muted,
                            fontSize: 13,
                            height: 1.5,
                          ),
                        ),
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
