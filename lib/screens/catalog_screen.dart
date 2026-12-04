import 'package:flutter/material.dart';

import '../animations/portal_motion.dart';
import '../l10n/portal_strings.dart';
import '../models/catalog_item.dart';
import '../theme/portal_theme.dart';
import '../widgets/catalog_detail.dart';
import '../widgets/floating_nav_bar.dart';
import '../widgets/glass_card.dart';
import '../widgets/portal_art.dart';
import '../widgets/service_card.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key, required this.items, required this.scene});

  final List<CatalogItem> items;
  final CampusScene scene;

  @override
  Widget build(BuildContext context) {
    final services = scene == CampusScene.services;
    return NestedScrollView(
      headerSliverBuilder: (context, _) => [
        SliverPadding(
          padding: const EdgeInsets.only(bottom: 14),
          sliver: SliverToBoxAdapter(
            child: CampusHero(
              title: services
                  ? context.tr('University Services', 'الخدمات الجامعية')
                  : context.tr('Technologies', 'التقنيات'),
              icon: services ? Icons.grid_view_rounded : Icons.code_rounded,
              scene: scene,
            ),
          ),
        ),
      ],
      body: LayoutBuilder(
        builder: (context, constraints) {
          final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
          final columns = scale > 1.20 || constraints.maxWidth < 355
              ? 1
              : constraints.maxWidth > 620
              ? 3
              : 2;
          final extent =
              (services ? (columns == 1 ? 112.0 : 158.0) : 106.0) +
              (scale - 1).clamp(0.0, 3.0) * 145;
          return GridView.builder(
            key: PageStorageKey(scene),
            padding: EdgeInsets.fromLTRB(
              pageGutter,
              0,
              pageGutter,
              FloatingNavBar.scrollClearanceOf(context),
            ),
            itemCount: items.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              mainAxisExtent: extent,
            ),
            itemBuilder: (context, index) {
              final item = items[index];
              return Reveal(
                key: ValueKey(item.id),
                order: index,
                child: services
                    ? ServiceCard(
                        item: item,
                        onOpen: () => showServiceDetail(context, item),
                      )
                    : _TechnologyCard(item: item),
              );
            },
          );
        },
      ),
    );
  }
}

class _TechnologyCard extends StatelessWidget {
  const _TechnologyCard({required this.item});

  final CatalogItem item;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsetsDirectional.fromSTEB(7, 8, 9, 8),
      highlight: true,
      child: Row(
        children: [
          Flexible(flex: 3, child: PortalArt(item.id, size: 62, width: 64)),
          const SizedBox(width: 7),
          Expanded(
            flex: 5,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title.of(context),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    height: 1.05,
                  ),
                ),
                const SizedBox(height: 5),
                Flexible(
                  child: Text(
                    item.description.of(context),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11.5,
                      height: 1.15,
                      color: muted,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
