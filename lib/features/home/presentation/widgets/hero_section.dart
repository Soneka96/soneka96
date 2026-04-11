import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:soneka96/l10n/app_localizations.dart';
import '../../../../shared/theme/color_palette.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  Future<void> _launch(String url) async {
    Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 72),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Eyebrow
          Text(
            l10n.heroEyebrow,
            style: GoogleFonts.inter(
              color: ColorPalette.accent,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 16),
          // H1
          Text(
            l10n.heroTitle,
            style: GoogleFonts.inter(
              color: ColorPalette.text,
              fontSize: 48,
              fontWeight: FontWeight.bold,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 20),
          // Subtitle
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Text(
              l10n.heroSubtitle,
              style: GoogleFonts.inter(
                color: ColorPalette.muted,
                fontSize: 17,
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 36),
          // Buttons row
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _HeroButton(
                label: l10n.heroButtonGitHub,
                url: 'https://github.com/Soneka96',
                isPrimary: true,
                onTap: _launch,
              ),
              _HeroButton(
                label: l10n.heroButtonViewPackages,
                url: 'https://pub.dev/publishers/soneka96.com/packages',
                isPrimary: false,
                onTap: _launch,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroButton extends StatelessWidget {
  final String label;
  final String url;
  final bool isPrimary;
  final Future<void> Function(String) onTap;

  const _HeroButton({
    required this.label,
    required this.url,
    required this.isPrimary,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (isPrimary) {
      return ElevatedButton(
        onPressed: () => onTap(url),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset('assets/icon.svg', width: 26, height: 26),
            const SizedBox(width: 10),
            Text(label),
          ],
        ),
      );
    }
    return OutlinedButton(
      onPressed: () => onTap(url),
      child: Text(label),
    );
  }
}
