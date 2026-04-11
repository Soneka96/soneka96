import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/color_palette.dart';

class TagWidget extends StatelessWidget {
  final String label;

  const TagWidget({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: ColorPalette.bgCode,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: ColorPalette.border),
      ),
      child: Text(
        label,
        style: GoogleFonts.jetBrainsMono(
          color: ColorPalette.muted,
          fontSize: 11,
        ),
      ),
    );
  }
}
