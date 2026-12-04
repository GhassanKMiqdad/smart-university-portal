import 'dart:math' as math;

import 'package:flutter/material.dart';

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
