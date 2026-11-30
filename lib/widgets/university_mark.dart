import 'package:material_ui/material_ui.dart';

class UniversityMark extends StatelessWidget {
  const UniversityMark({
    super.key,
    required this.size,
    required this.label,
    this.halo = false,
  });

  final double size;
  final String label;
  final bool halo;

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
          top: halo ? -32 : 0,
          left: halo ? -33 : 0,
          right: halo ? -33 : 0,
          bottom: halo ? -24 : 0,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                radius: .49,
                colors: halo
                    ? const [
                        Color(0xeac6a34d),
                        Color(0x887f7737),
                        Colors.transparent,
                      ]
                    : const [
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
