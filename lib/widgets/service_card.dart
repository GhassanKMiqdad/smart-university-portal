import 'package:flutter/material.dart';

import '../animations/portal_motion.dart';
import '../l10n/portal_strings.dart';
import '../models/catalog_item.dart';
import '../theme/portal_theme.dart';
import 'glass_card.dart';
import 'portal_art.dart';

class ServiceCard extends StatelessWidget {
  const ServiceCard({super.key, required this.item, required this.onOpen});

  final CatalogItem item;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) => DepthTap(
    onTap: onOpen,
    child: GlassCard(
      padding: const EdgeInsets.fromLTRB(11, 8, 11, 10),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final horizontal = constraints.maxWidth >= 225;
          final detailButton = SizedBox(
            width: 32,
            height: 32,
            child: IconButton(
              tooltip: context.tr('Details', 'التفاصيل'),
              padding: EdgeInsets.zero,
              onPressed: onOpen,
              icon: const Icon(
                Icons.arrow_forward_rounded,
                size: 18,
                color: warm,
              ),
            ),
          );
          final description = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                item.title.of(context),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  height: 1.13,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item.description.of(context),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  color: muted,
                  height: 1.24,
                ),
              ),
            ],
          );
          if (horizontal) {
            return Row(
              children: [
                PortalArt(item.id, size: 80, width: 80),
                const SizedBox(width: 10),
                Expanded(child: description),
                detailButton,
              ],
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Center(child: PortalArt(item.id, size: 68, width: 90)),
                    PositionedDirectional(
                      end: -4,
                      top: -3,
                      child: detailButton,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              description,
            ],
          );
        },
      ),
    ),
  );
}
