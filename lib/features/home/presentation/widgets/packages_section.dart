import 'package:flutter/material.dart';
import 'package:soneka96/l10n/app_localizations.dart';
import '../../../../shared/theme/color_palette.dart';
import '../../domain/entities/package_summary.dart';
import 'package_card.dart';

class PackagesSection extends StatelessWidget {
  final List<PackageSummary> packages;

  const PackagesSection({super.key, required this.packages});

  @override
  Widget build(BuildContext context) {
    AppLocalizations l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.sectionPackages,
          style: const TextStyle(
            color: ColorPalette.text,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        if (packages.isEmpty)
          const Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: CircularProgressIndicator(
                color: ColorPalette.accent,
                strokeWidth: 2,
              ),
            ),
          )
        else
          ...packages.map(
            (pkg) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: PackageCard(package: pkg),
            ),
          ),
      ],
    );
  }
}
