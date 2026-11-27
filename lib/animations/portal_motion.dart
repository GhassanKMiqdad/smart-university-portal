import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class Reveal extends StatelessWidget {
  const Reveal({super.key, required this.child, this.order = 0});

  final Widget child;
  final int order;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 380 + math.min(order, 6) * 36),
      curve: Curves.easeOutCubic,
      child: child,
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, (1 - value) * 13),
          child: child,
        ),
      ),
    );
  }
}

class FloatingArt extends StatefulWidget {
  const FloatingArt({super.key, required this.child});

  final Widget child;

  @override
  State<FloatingArt> createState() => _FloatingArtState();
}

class _FloatingArtState extends State<FloatingArt>
    with SingleTickerProviderStateMixin {
  late final AnimationController _float = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2800),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context) ||
        !TickerMode.valuesOf(context).enabled) {
      _float.stop();
    } else if (!_float.isAnimating) {
      _float.repeat();
    }
  }

  @override
  void dispose() {
    _float.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return widget.child;
    return AnimatedBuilder(
      animation: _float,
      child: RepaintBoundary(child: widget.child),
      builder: (context, child) {
        final wave = math.sin(_float.value * 2 * math.pi);
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0013)
            ..translateByDouble(0, wave * 4, 0, 1)
            ..rotateY(wave * 0.065),
          child: child,
        );
      },
    );
  }
}

class DepthTap extends StatefulWidget {
  const DepthTap({super.key, required this.child, required this.onTap});

  final Widget child;
  final VoidCallback onTap;

  @override
  State<DepthTap> createState() => _DepthTapState();
}

class _DepthTapState extends State<DepthTap> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: TweenAnimationBuilder<double>(
        tween: Tween(
          begin: 0,
          end: reduced
              ? 0
              : _pressed
              ? 1
              : _hovered
              ? -0.45
              : 0,
        ),
        duration: reduced ? Duration.zero : const Duration(milliseconds: 150),
        curve: Curves.easeOut,
        builder: (context, value, child) => Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0015)
            ..rotateX(value * 0.09)
            ..rotateY(value * -0.05)
            ..scaleByDouble(1 - value * 0.024, 1 - value * 0.024, 1, 1),
          child: child,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            onHighlightChanged: (value) => setState(() => _pressed = value),
            borderRadius: BorderRadius.circular(22),
            splashColor: Colors.white24,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

class GoldSweep extends StatelessWidget {
  const GoldSweep({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: -1.4, end: 1.4),
      duration: const Duration(milliseconds: 2200),
      curve: Curves.easeInOut,
      child: child,
      builder: (context, offset, child) => Stack(
        children: [
          child!,
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(19),
                  gradient: LinearGradient(
                    begin: Alignment(offset - .4, -1),
                    end: Alignment(offset + .4, 1),
                    colors: const [
                      Colors.transparent,
                      Color(0x48ffda67),
                      Colors.transparent,
                    ],
                    stops: const [0, .48, .55],
                    tileMode: TileMode.decal,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
