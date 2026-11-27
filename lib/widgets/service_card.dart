import 'package:material_ui/material_ui.dart';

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
      highlight: true,
      padding: const EdgeInsetsDirectional.fromSTEB(4, 5, 6, 5),
      child: Row(
        children: [
          PortalArt(item.id, size: 76, width: 72),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(_serviceIcon, size: 15, color: mint),
                    const Spacer(),
                    IconButton(
                      tooltip: context.tr('Details', 'التفاصيل'),
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 22,
                        minHeight: 20,
                      ),
                      visualDensity: VisualDensity.compact,
                      onPressed: onOpen,
                      icon: const Icon(
                        Icons.arrow_circle_right_rounded,
                        size: 14,
                        color: Color(0xffa9f2df),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  item.title.of(context),
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    height: 1.08,
                  ),
                ),
                const SizedBox(height: 3),
                Flexible(
                  child: Text(
                    item.description.of(context),
                    style: const TextStyle(
                      fontSize: 8.5,
                      color: light,
                      height: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );

  IconData get _serviceIcon => switch (item.id) {
    'registration' => Icons.assignment_outlined,
    'library' => Icons.menu_book_outlined,
    'learning' => Icons.ondemand_video_outlined,
    'exams' => Icons.fact_check_outlined,
    'advising' => Icons.forum_outlined,
    'scholarships' => Icons.school_outlined,
    'certificates' => Icons.workspace_premium_outlined,
    _ => Icons.support_agent_outlined,
  };
}
