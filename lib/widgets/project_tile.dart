import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../animations/portal_motion.dart';
import '../models/catalog_item.dart';
import '../theme/portal_theme.dart';
import 'catalog_detail.dart';
import 'glass_card.dart';
import 'portal_art.dart';

class ProjectTile extends StatelessWidget {
  const ProjectTile({
    super.key,
    required this.item,
    required this.onTap,
    this.compact = false,
  });

  final CatalogItem item;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(item.title.of(context), style: text.titleMedium),
        if (!compact) ...[
          const SizedBox(height: 4),
          Text(
            item.description.of(context),
            style: text.bodySmall?.copyWith(color: mint),
          ),
          const SizedBox(height: 7),
          Wrap(
            spacing: 9,
            runSpacing: 4,
            children: [
              for (final tag in item.tags)
                Text(
                  tagLabel(context, tag),
                  style: text.bodySmall?.copyWith(color: warm),
                ),
            ],
          ),
        ],
      ],
    );
    return DepthTap(
      onTap: onTap,
      child: GlassCard(
        highlight: true,
        padding: const EdgeInsets.all(9),
        child: compact
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(child: PortalArt(item.id, size: 64)),
                  details,
                ],
              )
            : Row(
                children: [
                  _ProjectArtwork(
                    child: Hero(
                      tag: 'project-${item.id}',
                      child: PortalArt(item.id, size: 95),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: details),
                  const SizedBox(width: 8),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    size: 17,
                    color: warm,
                  ),
                ],
              ),
      ),
    );
  }
}

class _ProjectArtwork extends StatelessWidget {
  const _ProjectArtwork({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    final scroll = Scrollable.of(context).position;
    return AnimatedBuilder(
      animation: scroll,
      child: child,
      builder: (context, child) => Transform.translate(
        offset: Offset(0, math.sin(scroll.pixels / 180) * 3.5),
        child: child,
      ),
    );
  }
}
