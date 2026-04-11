import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:soneka96/l10n/app_localizations.dart';
import '../theme/color_palette.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  Future<void> _launch(String url) async {
    Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations l10n = AppLocalizations.of(context)!;
    return Container(
      color: ColorPalette.bg,
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 860),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const Divider(color: ColorPalette.border, thickness: 1),
                const SizedBox(height: 24),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  children: [
                    Text(
                      l10n.footerBuiltBy,
                      style: const TextStyle(color: ColorPalette.muted, fontSize: 14),
                    ),
                    _FooterLink(
                      label: 'Soneka96',
                      url: 'https://github.com/Soneka96',
                      onTap: _launch,
                    ),
                    const Text(
                      ' · ',
                      style: TextStyle(color: ColorPalette.muted, fontSize: 14),
                    ),
                    _FooterLink(
                      label: 'pub.dev',
                      url:
                          'https://pub.dev/publishers/soneka96.com/packages',
                      onTap: _launch,
                    ),
                    const Text(
                      ' · ',
                      style: TextStyle(color: ColorPalette.muted, fontSize: 14),
                    ),
                    _FooterLink(
                      label: 'GitHub',
                      url: 'https://github.com/Soneka96',
                      onTap: _launch,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String label;
  final String url;
  final Future<void> Function(String) onTap;

  const _FooterLink({
    required this.label,
    required this.url,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTap(url),
      child: Text(
        label,
        style: const TextStyle(
          color: ColorPalette.muted,
          fontSize: 14,
          decoration: TextDecoration.underline,
          decorationColor: ColorPalette.muted,
        ),
      ),
    );
  }
}
