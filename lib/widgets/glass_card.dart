import 'package:flutter/material.dart';

import '../theme/portal_theme.dart';

class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(12),
    this.highlight = false,
    this.pale = false,
    this.tint,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool highlight;
  final bool pale;
  final Color? tint;

  @override
  Widget build(BuildContext context) {
    final base = tint ?? (pale ? const Color(0xffe4eee5) : panel);
    final top = Color.lerp(base, pale ? Colors.white : mint, pale ? .38 : .08)!;
    final edge = pale
        ? const Color(0x2411372c)
        : highlight
        ? const Color(0x66a6cbb9)
        : panelBorder;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: pale ? const Color(0x2911241a) : const Color(0x37000000),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [top, base],
            ),
          ),
          child: DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: edge),
            ),
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}
