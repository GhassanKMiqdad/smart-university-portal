import 'package:flutter/material.dart';

import '../theme/portal_theme.dart';

class AnimatedBackground extends StatelessWidget {
  const AnimatedBackground({super.key});

  @override
  Widget build(BuildContext context) => const RepaintBoundary(
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: deep,
        gradient: RadialGradient(
          center: Alignment(.65, -1.1),
          radius: 1.3,
          colors: [Color(0xff1d4940), deep],
        ),
      ),
      child: CustomPaint(painter: _BackgroundLines()),
    ),
  );
}

class _BackgroundLines extends CustomPainter {
  const _BackgroundLines();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x217ba993)
      ..style = PaintingStyle.stroke;
    for (var step = 0; step < 4; step++) {
      final offset = step * 19.0;
      final line = Path()
        ..moveTo(size.width * .62 + offset, 0)
        ..quadraticBezierTo(
          size.width * .87 + offset,
          size.height * .17,
          size.width * .57 + offset,
          size.height * .33,
        );
      canvas.drawPath(line, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _BackgroundLines oldDelegate) => false;
}
