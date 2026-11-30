import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/portal_theme.dart';
import '../widgets/animated_background.dart';
import '../widgets/portal_art.dart';
import '../widgets/university_mark.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _scene = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 3),
  )..forward();

  @override
  void dispose() {
    _scene.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    return Scaffold(
      body: AnimatedBuilder(
        animation: _scene,
        builder: (context, content) {
          final phase = reduced ? 0.0 : _scene.value;
          final entrance = reduced
              ? 1.0
              : Curves.easeOutCubic.transform(
                  (phase * 2.8 + .04).clamp(0.0, 1.0),
                );
          return Stack(
            fit: StackFit.expand,
            children: [
              AnimatedBackground(phase: phase, splash: true),
              _SplashDecoration(phase: phase),
              SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: math.max(0, constraints.maxHeight - 28),
                        ),
                        child: Align(
                          alignment: const Alignment(0, -.32),
                          child: Opacity(
                            opacity: entrance,
                            child: Transform.translate(
                              offset: Offset(0, 16 * (1 - entrance)),
                              child: Transform.scale(
                                scale: .92 + .08 * entrance,
                                child: content,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
        child: _SplashTitles(phase: _scene, reduced: reduced),
      ),
    );
  }
}

class _SplashDecoration extends StatelessWidget {
  const _SplashDecoration({required this.phase});

  final double phase;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth;
      final height = constraints.maxHeight;
      final scale = math.min(width / 490, height / 750);
      final drift = math.sin(phase * math.pi * 2) * 2;
      return IgnorePointer(
        child: Stack(
          fit: StackFit.expand,
          children: [
            Positioned(
              left: 0,
              top: 0,
              child: PortalArt(
                'splash_upper_ribbons',
                width: 292 * scale,
                size: 238 * scale,
                fit: BoxFit.fill,
              ),
            ),
            Positioned(
              right: 0,
              top: height * .041 - drift,
              child: PortalArt(
                'splash_cap',
                width: 194 * scale,
                size: 165 * scale,
                fit: BoxFit.fill,
              ),
            ),
            Positioned(
              left: 0,
              bottom: height * .12 + drift,
              child: PortalArt(
                'splash_campus',
                width: 361 * scale,
                size: 271 * scale,
                fit: BoxFit.fill,
              ),
            ),
            Positioned(
              right: 0,
              bottom: height * .20 - drift,
              child: PortalArt(
                'splash_book',
                width: 148 * scale,
                size: 109 * scale,
                fit: BoxFit.fill,
              ),
            ),
            Positioned(
              bottom: -2,
              left: 0,
              right: 0,
              child: PortalArt(
                'splash_lower_ribbons',
                width: width,
                size: height * .216,
                fit: BoxFit.fill,
              ),
            ),
          ],
        ),
      );
    },
  );
}

class _SplashTitles extends StatelessWidget {
  const _SplashTitles({required this.phase, required this.reduced});

  final Animation<double> phase;
  final bool reduced;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      const UniversityMark(
        size: 153,
        halo: true,
        label: 'جامعة الأقصى · Al-Aqsa University',
      ),
      const SizedBox(height: 6),
      const Text(
        'جامعة الأقصى',
        textDirection: TextDirection.rtl,
        style: TextStyle(
          fontFamily: 'Cairo',
          fontSize: 23,
          height: 1.12,
          fontWeight: FontWeight.w800,
          color: light,
        ),
      ),
      const Text(
        'AL-AQSA UNIVERSITY',
        textDirection: TextDirection.ltr,
        style: TextStyle(
          fontFamily: 'Plus Jakarta Sans',
          fontSize: 18,
          height: 1.12,
          fontWeight: FontWeight.w800,
          color: light,
        ),
      ),
      const SizedBox(height: 10),
      Container(
        width: 78,
        height: 2,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.transparent, warm, Colors.transparent],
          ),
        ),
      ),
      const SizedBox(height: 10),
      const Text(
        'البوابة الجامعية الذكية',
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: 'Cairo',
          fontSize: 26,
          fontWeight: FontWeight.w800,
          color: light,
        ),
      ),
      const Text(
        'Smart University Portal',
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: 'Plus Jakarta Sans',
          fontSize: 23,
          fontWeight: FontWeight.w800,
          color: warm,
        ),
      ),
      const SizedBox(height: 16),
      const Text(
        'بوابتك العصرية للحياة الجامعية',
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.center,
        style: TextStyle(fontFamily: 'Cairo', fontSize: 15, color: mint),
      ),
      const Text(
        'A modern gateway to academic life',
        textDirection: TextDirection.ltr,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: 'Plus Jakarta Sans',
          fontSize: 13,
          color: light,
        ),
      ),
      const SizedBox(height: 24),
      ExcludeSemantics(
        child: AnimatedBuilder(
          animation: phase,
          builder: (context, _) => Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < 3; i++)
                Transform.translate(
                  offset: Offset(
                    0,
                    reduced ? 0 : -3.4 * math.sin(phase.value * 18 + i),
                  ),
                  child: Container(
                    width: 7,
                    height: 7,
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: i == 1 ? warm : mint.withValues(alpha: .62),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    ],
  );
}
