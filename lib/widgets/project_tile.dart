import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../animations/portal_motion.dart';
import '../l10n/portal_strings.dart';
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
    this.coverArt,
    this.dense = false,
    this.number,
    this.saved = false,
    this.onSave,
  });

  final CatalogItem item;
  final VoidCallback onTap;
  final bool compact;
  final String? coverArt;
  final bool dense;
  final int? number;
  final bool saved;
  final VoidCallback? onSave;

  @override
  Widget build(BuildContext context) {
    final title = item.title.of(context);
    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: dense || compact ? 10 : 15,
            height: 1.12,
            fontWeight: FontWeight.w800,
          ),
        ),
        if (!compact) ...[
          const SizedBox(height: 3),
          Text(
            item.description.of(context),
            style: TextStyle(
              fontSize: dense ? 8.0 : 12,
              height: 1.18,
              color: light,
            ),
          ),
        ],
        const SizedBox(height: 3),
        Wrap(
          spacing: 3,
          runSpacing: 2,
          children: [
            for (final tag in item.tags)
              DecoratedBox(
                decoration: BoxDecoration(
                  color: const Color(0x7d022623),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 1,
                  ),
                  child: Text(
                    tagLabel(context, tag),
                    style: TextStyle(
                      fontSize: dense || compact ? 7 : 10,
                      color: warm,
                      height: 1.15,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
    if (compact) {
      return DepthTap(
        onTap: onTap,
        child: GlassCard(
          padding: const EdgeInsets.all(5),
          highlight: true,
          tint: switch (item.id) {
            'library_project' => const Color(0xff4a4228),
            'vision' => const Color(0xff12345e),
            _ => const Color(0xff076453),
          },
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 80),
            child: Stack(
              children: [
                PositionedDirectional(
                  start: -4,
                  top: -8,
                  child: PortalArt(coverArt ?? item.id, size: 83, width: 65),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 41, top: 23),
                  child: details,
                ),
                const PositionedDirectional(
                  end: 2,
                  top: 1,
                  child: Icon(
                    Icons.arrow_outward_rounded,
                    size: 13,
                    color: mint,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
    return DepthTap(
      onTap: onTap,
      child: GlassCard(
        highlight: true,
        padding: EdgeInsets.all(dense ? 4 : 8),
        child: Stack(
          children: [
            Row(
              children: [
                _ProjectArtwork(
                  child: Hero(
                    tag: 'project-${item.id}',
                    child: PortalArt(
                      item.id,
                      size: dense ? 55 : 84,
                      width: dense ? 66 : 99,
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(
                      end: onSave == null
                          ? 0
                          : dense
                          ? 15
                          : 34,
                    ),
                    child: details,
                  ),
                ),
              ],
            ),
            if (number != null)
              PositionedDirectional(
                top: 1,
                start: 1,
                child: CircleAvatar(
                  radius: dense ? 7 : 9,
                  backgroundColor: warm,
                  foregroundColor: deep,
                  child: Text(
                    '$number',
                    style: const TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            if (onSave != null)
              PositionedDirectional(
                top: -5,
                end: -5,
                child: IconButton(
                  tooltip: saved
                      ? context.tr('Remove saved project', 'إلغاء حفظ المشروع')
                      : context.tr('Save project', 'حفظ المشروع'),
                  padding: const EdgeInsets.all(3),
                  constraints: const BoxConstraints(
                    minWidth: 29,
                    minHeight: 28,
                  ),
                  visualDensity: VisualDensity.compact,
                  onPressed: onSave,
                  icon: Icon(
                    saved ? Icons.favorite : Icons.favorite_border,
                    size: 13,
                    color: saved ? warm : mint,
                  ),
                ),
              ),
            const PositionedDirectional(
              end: 1,
              bottom: 1,
              child: Icon(
                Icons.arrow_circle_right_rounded,
                size: 13,
                color: warm,
              ),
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
