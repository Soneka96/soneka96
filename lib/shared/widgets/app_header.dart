import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:soneka96/l10n/app_localizations.dart';
import '../theme/color_palette.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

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
      height: 56,
      color: ColorPalette.bg.withValues(alpha: 0.92),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 860),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                // Logo
                Row(
                  children: [
                    SvgPicture.asset(
                      'assets/icon.svg',
                      width: 28,
                      height: 28,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'soneka96',
                      style: GoogleFonts.jetBrainsMono(
                        color: ColorPalette.text,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                // Nav links
                _NavLink(
                  label: l10n.navGitHub,
                  url: 'https://github.com/Soneka96',
                  onTap: _launch,
                ),
                const SizedBox(width: 24),
                _NavLink(
                  label: l10n.navPubDev,
                  url:
                      'https://pub.dev/publishers/soneka96.com/packages',
                  onTap: _launch,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  final String label;
  final String url;
  final Future<void> Function(String) onTap;

  const _NavLink({
    required this.label,
    required this.url,
    required this.onTap,
  });

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => widget.onTap(widget.url),
        child: Text(
          widget.label,
          style: TextStyle(
            color: _hovered ? ColorPalette.text : ColorPalette.muted,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
