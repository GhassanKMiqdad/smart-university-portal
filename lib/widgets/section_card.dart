import 'package:material_ui/material_ui.dart';

import '../theme/portal_theme.dart';
import 'glass_card.dart';

class SectionHeading extends StatelessWidget {
  const SectionHeading({
    super.key,
    required this.title,
    required this.icon,
    this.trailing,
  });

  final String title;
  final IconData icon;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      DecoratedBox(
        decoration: BoxDecoration(
          color: emerald,
          borderRadius: BorderRadius.circular(11),
          border: Border.all(color: const Color(0xff669382)),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Icon(icon, color: warm, size: 17),
        ),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: Text(title, style: Theme.of(context).textTheme.titleLarge),
      ),
      ?trailing,
    ],
  );
}

class SectionCard extends StatelessWidget {
  const SectionCard({
    super.key,
    required this.title,
    required this.icon,
    required this.child,
    this.highlight = false,
  });

  final String title;
  final IconData icon;
  final Widget child;
  final bool highlight;

  @override
  Widget build(BuildContext context) => GlassCard(
    highlight: highlight,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(title: title, icon: icon),
        const SizedBox(height: 10),
        child,
      ],
    ),
  );
}
