import 'package:material_ui/material_ui.dart';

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
    final radius = BorderRadius.circular(16);
    final base =
        tint ?? (pale ? const Color(0xffd5eee5) : const Color(0xff063b36));
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: pale ? const Color(0x5c316f61) : const Color(0x88000e0e),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
          if (highlight)
            const BoxShadow(color: Color(0x6356f4df), blurRadius: 9),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: Stack(
          fit: StackFit.passthrough,
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: pale
                        ? [
                            const Color(0xfff2fcf8),
                            base,
                            const Color(0xffc2e2dc),
                          ]
                        : [
                            const Color(0xff227a73),
                            base,
                            const Color(0xff094b3f),
                          ],
                    stops: const [0, .48, 1],
                  ),
                ),
              ),
            ),
            if (!pale)
              const Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: Alignment(-1, -.9),
                      radius: 1.2,
                      colors: [Color(0x6a8affeb), Color(0x00279276)],
                    ),
                  ),
                ),
              ),
            Padding(padding: padding, child: child),
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(painter: _GlassEdge(highlight, pale)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _GlassEdge extends CustomPainter {
  const _GlassEdge(this.highlight, this.pale);

  final bool highlight;
  final bool pale;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    final outer = RRect.fromRectAndRadius(
      bounds.deflate(.8),
      const Radius.circular(15),
    );
    if (highlight) {
      final edge = Path()
        ..moveTo(size.width * .52, size.height - 2)
        ..lineTo(size.width - 16, size.height - 2)
        ..quadraticBezierTo(
          size.width - 2,
          size.height - 2,
          size.width - 2,
          size.height - 15,
        )
        ..lineTo(size.width - 2, size.height * .61);
      canvas.drawPath(
        edge,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 8
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6)
          ..shader = const LinearGradient(
            colors: [Colors.transparent, Color(0xe3ffd369)],
          ).createShader(bounds),
      );
      final rim = Path()
        ..moveTo(1.8, size.height * .46)
        ..lineTo(1.8, 15)
        ..quadraticBezierTo(1.8, 1.8, 15, 1.8)
        ..lineTo(size.width * .83, 1.8);
      canvas.drawPath(
        rim,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3)
          ..shader = const LinearGradient(
            colors: [Color(0xb2d1fff3), Color(0x507ef9de), Colors.transparent],
          ).createShader(bounds),
      );
    }
    canvas.drawRRect(
      outer,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.35
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: pale
              ? [Colors.white, const Color(0x999cd7cd), Colors.white]
              : [
                  const Color(0xffa0f5dc),
                  const Color(0xff479b8a),
                  highlight ? warm : mint,
                ],
          stops: const [0, .58, 1],
        ).createShader(bounds),
    );
  }

  @override
  bool shouldRepaint(covariant _GlassEdge oldDelegate) =>
      highlight != oldDelegate.highlight || pale != oldDelegate.pale;
}
