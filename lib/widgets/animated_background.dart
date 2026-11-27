import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/portal_theme.dart';

class AnimatedBackground extends StatelessWidget {
  const AnimatedBackground({super.key, this.phase = 0, this.splash = false});

  final double phase;
  final bool splash;

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: CustomPaint(painter: _Ribbons(phase, splash), size: Size.infinite),
  );
}

class _Ribbons extends CustomPainter {
  const _Ribbons(this.phase, this.splash);

  final double phase;
  final bool splash;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    canvas.drawRect(
      bounds,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(0.72, -0.62),
          radius: 1.25,
          colors: [Color(0xff17695d), Color(0xff06382e), deep],
          stops: [0, 0.57, 1],
        ).createShader(bounds),
    );
    final scaled = math.sin(phase * math.pi * 2) * size.height * .012;
    final edges = splash ? [0.10, 0.87] : [0.065, 0.91];
    for (var i = 0; i < edges.length; i++) {
      final y = size.height * edges[i] + scaled;
      final bend = size.height * (splash ? .18 : .075) * (i == 0 ? -1 : 1);
      final path = Path()
        ..moveTo(-25, y + bend)
        ..cubicTo(
          size.width * .26,
          y - bend,
          size.width * .72,
          y + bend * .7,
          size.width + 25,
          y - bend,
        );
      final fill = Path.from(path)
        ..cubicTo(
          size.width * .72,
          y + bend,
          size.width * .26,
          y - bend * .77,
          -25,
          y + bend + size.height * .055,
        )
        ..close();
      final alpha = splash ? 0.85 : 0.37;
      canvas.drawPath(
        fill,
        Paint()
          ..shader = LinearGradient(
            colors: [
              Colors.transparent,
              green.withValues(alpha: alpha),
              const Color(0xff125649),
              warm.withValues(alpha: alpha),
            ],
          ).createShader(bounds),
      );
      canvas.drawPath(
        path,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = splash ? 1.9 : 1.0
          ..shader = LinearGradient(
            colors: [
              gold.withValues(alpha: alpha),
              Colors.transparent,
              mint,
              warm.withValues(alpha: alpha),
            ],
          ).createShader(bounds),
      );
    }
    for (var i = 0; i < 25; i++) {
      final x = size.width * ((i * 73 % 103) / 103);
      final y = size.height * ((i * 41 % 107) / 107) + scaled;
      final shimmer = .16 + .13 * math.sin(phase * math.pi * 2 + i);
      canvas.drawCircle(
        Offset(x, y),
        i % 7 == 0 ? 2.3 : 1.1,
        Paint()..color = warm.withValues(alpha: shimmer),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _Ribbons oldDelegate) =>
      phase != oldDelegate.phase || splash != oldDelegate.splash;
}
