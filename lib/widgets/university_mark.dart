import 'package:flutter/material.dart';

class UniversityMark extends StatelessWidget {
  const UniversityMark({super.key, required this.size, required this.label});

  final double size;
  final String label;

  @override
  Widget build(BuildContext context) {
    final emblem = Image.asset(
      'assets/logos/emblem.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      semanticLabel: label,
    );
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                radius: .49,
                colors: const [
                  Color(0x5eb69642),
                  Color(0x14b69642),
                  Colors.transparent,
                ],
                stops: const [0, .48, 1],
              ),
            ),
          ),
        ),
        emblem,
      ],
    );
  }
}
