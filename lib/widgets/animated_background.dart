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
            top: -6,
            left: 0,
            child: PortalArt(
              'leaves_top',
              size: 42,
              width: 227,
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
            (home
                    ? const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xff043936),
                          Color(0xff07453d),
                          Color(0xffd8f0ec),
                          Color(0xffe5f6f6),
                          Color(0xffa2d8d4),
                          Color(0xff085a48),
                          deep,
                        ],
                        stops: [0, .27, .47, .77, .88, .94, 1],
                      )
                    : const RadialGradient(
                        center: Alignment(.38, .05),
                        radius: .94,
                        colors: [
                          Color(0xff08766a),
                          Color(0xff03504a),
                          Color(0xff022522),
                          deep,
                        ],
                        stops: [0, .51, .89, 1],
                      ))
                .createShader(bounds),
    );
    final wave = math.sin(phase * math.pi * 2) * size.height * .012;
    final w = size.width;
    final h = size.height;
    if (splash) {
      _ribbon(
        canvas,
        bounds,
        Path()
          ..moveTo(-8, h * .25 + wave)
          ..cubicTo(w * .10, h * .13, w * .18, h * .05, w * .44, -20)
          ..lineTo(w * .31, -20)
          ..cubicTo(w * .21, h * .026, w * .04, h * .15, -8, h * .25)
          ..close(),
        true,
      );
      _ribbon(
        canvas,
        bounds,
        Path()
          ..moveTo(-8, h * .28 + wave)
          ..cubicTo(w * .22, h * .23, w * .22, h * .08, w * .58, -12)
          ..lineTo(w * .48, -12)
          ..cubicTo(w * .14, h * .065, w * .10, h * .14, -8, h * .28)
          ..close(),
        false,
      );
    }
    for (var i = 0; i < 3; i++) {
      final y = h * (splash ? .92 : .93) + i * 14.0 + wave;
      final path = Path()
        ..moveTo(-9, y + 31)
        ..cubicTo(w * .18, y - 34, w * .46, y - 30, w * .62, y - 11)
        ..quadraticBezierTo(w * .86, y + 11, w + 9, y - 26 - i * 13)
        ..lineTo(w + 9, y - 22 - i * 12)
        ..cubicTo(w * .72, y + 19, w * .36, y - 24, -9, y + 40)
        ..close();
      _ribbon(canvas, bounds, path, i == 1);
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
