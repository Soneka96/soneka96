import 'package:flutter/material.dart';
import '../theme/color_palette.dart';
import 'app_header.dart';
import 'app_footer.dart';

class NavScaffold extends StatelessWidget {
  final Widget child;

  const NavScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorPalette.bg,
      body: SelectionArea(
        child: Column(
        children: [
          const AppHeader(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 860),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: child,
                      ),
                    ),
                  ),
                  const AppFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }
}
