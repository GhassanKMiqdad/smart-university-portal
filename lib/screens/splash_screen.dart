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
              Positioned(
                left: -8,
                bottom: 26 + phase * 12,
                child: const Opacity(
                  opacity: .79,
                  child: PortalArt(
                    'splash_campus',
                    size: 253,
                    width: 338,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const PositionedDirectional(
                top: 30,
                end: 7,
                child: Icon(
                  Icons.school_outlined,
                  color: Color(0x5077d5bf),
                  size: 107,
                ),
              ),
              const PositionedDirectional(
                bottom: 142,
                end: 24,
                child: Icon(
                  Icons.menu_book_outlined,
                  color: Color(0x4677d5bf),
                  size: 91,
                ),
              ),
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
                          alignment: const Alignment(0, -.38),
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
        label: 'جامعة الأقصى · Al-Aqsa University',
      ),
      const SizedBox(height: 6),
      const Text(
        'جامعة الأقصى',
        textDirection: TextDirection.rtl,
        style: TextStyle(
          fontFamily: 'Cairo',
          fontSize: 19,
          fontWeight: FontWeight.w800,
          color: light,
        ),
      ),
      const Text(
        'AL-AQSA UNIVERSITY',
        textDirection: TextDirection.ltr,
        style: TextStyle(
          fontFamily: 'Plus Jakarta Sans',
          fontSize: 15,
          fontWeight: FontWeight.w800,
          color: light,
        ),
      ),
      const SizedBox(height: 16),
      Container(
        width: 78,
        height: 2,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.transparent, warm, Colors.transparent],
          ),
        ),
      ),
      const SizedBox(height: 16),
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
      const SizedBox(height: 29),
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
