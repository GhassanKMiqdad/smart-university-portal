import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/portal_theme.dart';
import 'portal_art.dart';

class AnimatedBackground extends StatelessWidget {
  const AnimatedBackground({
    super.key,
    this.phase = 0,
    this.splash = false,
    this.home = false,
  });

  final double phase;
  final bool splash;
  final bool home;

  @override
  Widget build(BuildContext context) => RepaintBoundary(
    child: Stack(
      fit: StackFit.expand,
      children: [
        CustomPaint(painter: _Ribbons(phase, splash, home)),
        if (!splash) ...[
          const Positioned(
            top: 0,
            left: 0,
            child: PortalArt(
              'leaves_top',
              size: 82,
              width: 191,
              fit: BoxFit.fill,
            ),
          ),
          const Positioned(
            top: 20,
            left: 0,
            child: PortalArt('leaves_side', size: 63, width: 36),
          ),
          const Positioned(
            bottom: 0,
            left: 0,
            child: PortalArt(
              'leaves_bottom',
              size: 120,
              width: 26,
              fit: BoxFit.fill,
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Transform.flip(
              flipX: true,
              child: const PortalArt(
                'leaves_bottom',
                size: 120,
                width: 26,
                fit: BoxFit.fill,
              ),
            ),
          ),
        ],
      ],
    ),
  );
}

class _Ribbons extends CustomPainter {
  const _Ribbons(this.phase, this.splash, this.home);

  final double phase;
  final bool splash;
  final bool home;

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    canvas.drawRect(
      bounds,
      Paint()
        ..shader =
            (splash
                    ? const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xff00271f),
                          Color(0xff03392a),
                          Color(0xff023c2e),
                          Color(0xff086954),
                          Color(0xff00392a),
                        ],
                        stops: [0, .30, .54, .78, 1],
                      )
                    : home
                    ? const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xff003135),
                          Color(0xff034c43),
                          Color(0xff062f28),
                          Color(0xffd3ebea),
                          Color(0xffe8f7f8),
                          Color(0xffb4d9d4),
                          Color(0xff084e42),
                          deep,
                        ],
                        stops: [0, .19, .32, .46, .73, .875, .945, 1],
                      )
                    : const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xff004148),
                          Color(0xff043937),
                          Color(0xff032d29),
                          Color(0xff004c44),
                          Color(0xff002b24),
                        ],
                        stops: [0, .24, .52, .78, 1],
                      ))
                .createShader(bounds),
    );
    final wave = math.sin(phase * math.pi * 2) * size.height * .012;
    final w = size.width;
    final h = size.height;
    if (!splash) {
      for (var i = 0; i < 3; i++) {
        final y = h * .919 + i * 14.0 + wave;
        final path = Path()
          ..moveTo(-9, y + 31)
          ..cubicTo(w * .18, y - 34, w * .46, y - 30, w * .62, y - 11)
          ..quadraticBezierTo(w * .86, y + 11, w + 9, y - 26 - i * 13)
          ..lineTo(w + 9, y - 22 - i * 12)
          ..cubicTo(w * .72, y + 19, w * .36, y - 24, -9, y + 40)
          ..close();
        _ribbon(canvas, bounds, path, i == 1);
      }
    }
    for (var i = 0; i < 24; i++) {
      final x = w * ((i * 73 % 103) / 103);
      final y = h * ((i * 41 % 107) / 107) + wave;
      final glow = .13 + .10 * math.sin(phase * math.pi * 2 + i);
      canvas.drawCircle(
        Offset(x, y),
        i % 7 == 0 ? 1.9 : .9,
        Paint()..color = warm.withValues(alpha: glow),
      );
    }
  }

  void _ribbon(Canvas canvas, Rect bounds, Path path, bool metallic) {
    canvas.drawPath(
      path,
      Paint()
        ..shader = LinearGradient(
          colors: metallic
              ? const [
                  Color(0xff166448),
                  Color(0xfff6c65f),
                  Color(0xfffff5b0),
                  Color(0xffb67826),
                  warm,
                ]
              : const [
                  Color(0xff147c6b),
                  Color(0xff012e23),
                  Color(0xff046a53),
                  Color(0xff0b934e),
                  gold,
                ],
        ).createShader(bounds),
    );
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = .9
        ..shader = const LinearGradient(
          colors: [Colors.transparent, warm, mint, warm],
        ).createShader(bounds),
    );
  }

  @override
  bool shouldRepaint(covariant _Ribbons oldDelegate) =>
      phase != oldDelegate.phase ||
      splash != oldDelegate.splash ||
      home != oldDelegate.home;
}
