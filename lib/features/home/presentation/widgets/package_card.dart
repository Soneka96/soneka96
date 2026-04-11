import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../shared/navigation/app_routes.dart';
import '../../../../shared/theme/color_palette.dart';
import '../../../../shared/widgets/badge_widget.dart';
import '../../../../shared/widgets/tag_widget.dart';
import '../../domain/entities/package_summary.dart';

class PackageCard extends StatefulWidget {
  final PackageSummary package;

  const PackageCard({super.key, required this.package});

  @override
  State<PackageCard> createState() => _PackageCardState();
}

class _PackageCardState extends State<PackageCard> {
  bool _isHovered = false;

  Future<void> _launch(String url) async {
    Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: widget.package.hasDetailPage
          ? SystemMouseCursors.click
          : MouseCursor.defer,
      child: GestureDetector(
        onTap: widget.package.hasDetailPage
            ? () => context.go(AppRoutes.packageDetailPath(widget.package.id))
            : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: ColorPalette.bgCard,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: _isHovered ? ColorPalette.accent.withValues(alpha: 0.5) : ColorPalette.border,
            ),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: ColorPalette.accent.withValues(alpha: 0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 4),
                    )
                  ]
                : [],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row: name + badge
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      widget.package.name,
                      style: GoogleFonts.jetBrainsMono(
                        color: ColorPalette.text,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  BadgeWidget(
                    text: widget.package.version,
                    variant: widget.package.version == 'live'
                        ? BadgeVariant.beta
                        : BadgeVariant.stable,
                  ),
                ],
              ),
              const SizedBox(height: 10),
              // Description
              Text(
                widget.package.description,
                style: const TextStyle(
                  color: ColorPalette.muted,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 14),
              // Tags row
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: widget.package.tags
                    .map((tag) => TagWidget(label: tag))
                    .toList(),
              ),
              const SizedBox(height: 16),
              // Links row
              Row(
                children: [
                  if (widget.package.pubDevUrl != null) ...[
                    _ExternalLink(
                      label: 'pub.dev ↗',
                      url: widget.package.pubDevUrl!,
                      onTap: _launch,
                    ),
                    const SizedBox(width: 16),
                  ],
                  _ExternalLink(
                    label: 'GitHub ↗',
                    url: widget.package.githubUrl,
                    onTap: _launch,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExternalLink extends StatefulWidget {
  final String label;
  final String url;
  final Future<void> Function(String) onTap;

  const _ExternalLink({
    required this.label,
    required this.url,
    required this.onTap,
  });

  @override
  State<_ExternalLink> createState() => _ExternalLinkState();
}

class _ExternalLinkState extends State<_ExternalLink> {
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
            color: _hovered ? ColorPalette.accent2 : ColorPalette.accent,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
