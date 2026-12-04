import 'package:flutter/material.dart';

import '../models/catalog_item.dart';
import '../theme/portal_theme.dart';
import 'glass_card.dart';
import 'portal_art.dart';

class ProjectTile extends StatelessWidget {
  const ProjectTile({super.key, required this.item});

  final CatalogItem item;

  @override
  Widget build(BuildContext context) => GlassCard(
    padding: const EdgeInsets.all(11),
    child: Row(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(13),
            gradient: const RadialGradient(colors: [Color(0xff31594d), deep]),
          ),
          child: PortalArt(item.id, size: 78, width: 105),
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.title.of(context),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 5),
              Text(
                item.description.of(context),
                style: const TextStyle(fontSize: 13, height: 1.3, color: muted),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
