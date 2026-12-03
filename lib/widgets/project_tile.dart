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
    this.saved = false,
    this.onSave,
  });

  final CatalogItem item;
  final VoidCallback onTap;
  final bool compact;
  final String? coverArt;
  final bool dense;
  final bool saved;
  final VoidCallback? onSave;

  @override
  Widget build(BuildContext context) {
    final title = item.title.of(context);
    if (compact) return _projectPreview(context, title);

    final artHeight = dense ? 91.0 : 114.0;
    final artworkTone = switch (item.category) {
      ProjectCategory.mobile => const Color(0xff28584b),
      ProjectCategory.web => const Color(0xff29575b),
      ProjectCategory.ai => const Color(0xff37465f),
      ProjectCategory.data => const Color(0xff5a4e33),
      ProjectCategory.others || null => const Color(0xff3c5441),
    };
    return DepthTap(
      onTap: onTap,
      child: GlassCard(
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: artHeight,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(.08, .04),
                  radius: 1.12,
                  colors: [artworkTone, deep],
                ),
                border: const Border(bottom: BorderSide(color: panelBorder)),
              ),
              child: Stack(
                children: [
                  Center(
                    child: _ProjectArtwork(
                      child: PortalArt(
                        item.id,
                        size: artHeight - 10,
                        width: artHeight * 1.35,
                      ),
                    ),
                  ),
                  if (onSave != null)
                    PositionedDirectional(
                      top: 2,
                      end: 2,
                      child: IconButton(
                        tooltip: saved
                            ? context.tr(
                                'Remove saved project',
                                'إلغاء حفظ المشروع',
                              )
                            : context.tr('Save project', 'حفظ المشروع'),
                        onPressed: onSave,
                        icon: Icon(
                          saved ? Icons.favorite : Icons.favorite_border,
                          size: 18,
                          color: saved ? warm : light,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(11, 10, 11, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: dense ? 14 : 17,
                      height: 1.17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    item.description.of(context),
                    style: TextStyle(
                      fontSize: dense ? 12 : 13,
                      height: 1.3,
                      color: muted,
                    ),
                  ),
                  if (item.tags.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(
                      item.tags
                          .map((tag) => tagLabel(context, tag))
                          .join(' · '),
                      style: const TextStyle(
                        fontSize: 11,
                        height: 1.24,
                        color: warm,
                      ),
                    ),
                  ],
                ],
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
        'library_project' => const Color(0xff3f392f),
        'vision' => const Color(0xff1f3347),
        _ => const Color(0xff153a2e),
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            alignment: AlignmentDirectional.center,
            children: [
              PortalArt(coverArt ?? item.id, size: 69, width: 86),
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
              padding: const EdgeInsetsDirectional.fromSTEB(9, 5, 9, 9),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.textScalerOf(context).scale(12) * 2.3,
                ),
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 12,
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
