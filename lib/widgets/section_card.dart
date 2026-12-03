import 'package:flutter/material.dart';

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
          color: panel,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: panelBorder),
        ),
        child: Padding(
          padding: const EdgeInsets.all(5),
          child: Icon(icon, color: warm, size: 15),
        ),
      ),
      const SizedBox(width: 8),
      Expanded(
        child: Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(color: light, fontSize: 17),
        ),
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
    padding: const EdgeInsets.all(13),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeading(title: title, icon: icon),
        const SizedBox(height: 9),
        child,
      ],
    ),
  );
}
