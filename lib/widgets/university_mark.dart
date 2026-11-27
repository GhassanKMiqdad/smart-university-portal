import 'package:material_ui/material_ui.dart';

class UniversityMark extends StatelessWidget {
  const UniversityMark({super.key, required this.size, required this.label});

  final double size;
  final String label;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      gradient: RadialGradient(
        colors: [
          const Color(0xffb69642).withValues(alpha: .37),
          const Color(0xffb69642).withValues(alpha: .08),
          Colors.transparent,
        ],
      ),
    ),
    child: Image.asset(
      'assets/logos/emblem.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      semanticLabel: label,
    ),
  );
}
