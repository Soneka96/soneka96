import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/color_palette.dart';

class CodeBlock extends StatefulWidget {
  final String code;
  final bool showCopy;

  const CodeBlock({
    super.key,
    required this.code,
    this.showCopy = true,
  });

  @override
  State<CodeBlock> createState() => _CodeBlockState();
}

class _CodeBlockState extends State<CodeBlock> {
  bool _copied = false;

  Future<void> _copyToClipboard() async {
    await Clipboard.setData(ClipboardData(text: widget.code));
    setState(() => _copied = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _copied = false);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: ColorPalette.bgCode,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: ColorPalette.border),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              widget.code,
              style: GoogleFonts.jetBrainsMono(
                color: ColorPalette.text,
                fontSize: 13,
                height: 1.6,
              ),
            ),
          ),
          if (widget.showCopy)
            Positioned(
              top: 8,
              right: 8,
              child: InkWell(
                onTap: _copyToClipboard,
                borderRadius: BorderRadius.circular(4),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: ColorPalette.border,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    _copied ? 'Copied!' : 'Copy',
                    style: TextStyle(
                      color: _copied
                          ? ColorPalette.stable
                          : ColorPalette.muted,
                      fontSize: 11,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
