import 'package:flutter/material.dart';
import '../theme/color_palette.dart';

enum BadgeVariant { stable, beta, unknown }

class BadgeWidget extends StatelessWidget {
  final String text;
  final BadgeVariant variant;

  const BadgeWidget({
    super.key,
    required this.text,
    this.variant = BadgeVariant.stable,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor;
    Color textColor;

    switch (variant) {
      case BadgeVariant.stable:
        bgColor = ColorPalette.stable.withValues(alpha: 0.15);
        textColor = ColorPalette.stable;
        break;
      case BadgeVariant.beta:
        bgColor = ColorPalette.accent.withValues(alpha: 0.15);
        textColor = ColorPalette.accent2;
        break;
      case BadgeVariant.unknown:
        bgColor = ColorPalette.border;
        textColor = ColorPalette.muted;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: textColor.withValues(alpha: 0.3)),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}
