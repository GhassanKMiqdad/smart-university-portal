import 'package:material_ui/material_ui.dart';

import '../theme/portal_theme.dart';

class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(12),
    this.highlight = false,
    this.pale = false,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool highlight;
  final bool pale;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: highlight
              ? gold.withValues(alpha: .82)
              : const Color(0xff589e88),
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: pale
              ? const [Color(0xffe0f4ea), Color(0xff9fd2bf)]
              : highlight
              ? const [Color(0xff267b61), Color(0xff08483c), Color(0xff1f4936)]
              : const [Color(0xff1c6155), Color(0xff10443b), Color(0xff0b352c)],
        ),
        boxShadow: [
          const BoxShadow(
            color: Color(0x66001611),
            blurRadius: 13,
            offset: Offset(0, 6),
          ),
          if (highlight)
            BoxShadow(color: gold.withValues(alpha: .26), blurRadius: 11),
        ],
      ),
      child: Padding(padding: padding, child: child),
    );
  }
}
