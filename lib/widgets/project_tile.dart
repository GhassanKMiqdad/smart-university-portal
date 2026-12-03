import 'dart:math' as math;

import 'package:flutter/material.dart';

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
    if (compact) return _projectPreview(context, title);

    return DepthTap(
      onTap: onTap,
      child: GlassCard(
        highlight: true,
        padding: EdgeInsets.all(dense ? 5 : 8),
        child: Stack(
          alignment: AlignmentDirectional.centerStart,
          children: [
            Row(
              children: [
                _ProjectArtwork(
                  child: PortalArt(
                    item.id,
                    size: dense ? 61 : 84,
                    width: dense ? 57 : 88,
                  ),
                ),
                SizedBox(width: dense ? 5 : 9),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: TextStyle(
                                fontSize: dense ? 11 : 15,
                                height: 1.14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          if (onSave != null)
                            SizedBox(
                              width: dense ? 24 : 44,
                              height: dense ? 23 : 32,
                              child: IconButton(
                                tooltip: saved
                                    ? context.tr(
                                        'Remove saved project',
                                        'إلغاء حفظ المشروع',
                                      )
                                    : context.tr('Save project', 'حفظ المشروع'),
                                padding: EdgeInsets.zero,
                                onPressed: onSave,
                                icon: Icon(
                                  saved
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  size: dense ? 14 : 19,
                                  color: saved ? warm : mint,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item.description.of(context),
                        style: TextStyle(
                          fontSize: dense ? 9 : 12,
                          height: 1.18,
                          color: light,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item.tags
                            .map((tag) => tagLabel(context, tag))
                            .join(' · '),
                        style: TextStyle(
                          fontSize: dense ? 8 : 10,
                          height: 1.16,
                          color: warm,
                        ),
                      ),
                    ],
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
            PositionedDirectional(
              start: dense ? 43 : 72,
              bottom: 0,
              child: const Icon(
                Icons.arrow_circle_right_outlined,
                size: 13,
                color: warm,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _projectPreview(BuildContext context, String title) => DepthTap(
    onTap: onTap,
    child: GlassCard(
      padding: EdgeInsets.zero,
      highlight: true,
      tint: switch (item.id) {
        'library_project' => const Color(0xff51482f),
        'vision' => const Color(0xff12345e),
        _ => const Color(0xff066557),
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            alignment: AlignmentDirectional.center,
            children: [
              PortalArt(coverArt ?? item.id, size: 60, width: 76),
              const PositionedDirectional(
                end: 7,
                top: 8,
                child: Icon(Icons.arrow_outward_rounded, size: 14, color: mint),
              ),
            ],
          ),
          DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color(0x08001818), Color(0xff022824)],
              ),
            ),
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(7, 2, 7, 7),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.textScalerOf(context).scale(11) * 2.3,
                ),
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 11,
                    height: 1.15,
                    fontWeight: FontWeight.w800,
                    color: light,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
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
