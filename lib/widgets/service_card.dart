import 'package:material_ui/material_ui.dart';

import '../animations/portal_motion.dart';
import '../l10n/portal_strings.dart';
import '../models/catalog_item.dart';
import '../theme/portal_theme.dart';
import 'custom_button.dart';
import 'glass_card.dart';
import 'portal_art.dart';

class ServiceCard extends StatelessWidget {
  const ServiceCard({super.key, required this.item, required this.onOpen});

  final CatalogItem item;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return DepthTap(
      onTap: onOpen,
      child: GlassCard(
        highlight: true,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Row(
                children: [
                  PortalArt(item.id, size: 44),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      item.title.of(context),
                      softWrap: true,
                      style: text.titleMedium?.copyWith(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
            Text(
              item.description.of(context),
              style: text.bodySmall?.copyWith(color: mint),
            ),
            const SizedBox(height: 3),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: CustomButton(
                label: context.tr('Details', 'التفاصيل'),
                icon: Icons.arrow_forward_rounded,
                onPressed: onOpen,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
