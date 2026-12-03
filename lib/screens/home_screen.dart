import 'package:flutter/material.dart';

import '../animations/portal_motion.dart';
import '../data/catalog.dart';
import '../l10n/portal_strings.dart';
import '../theme/portal_theme.dart';
import '../widgets/catalog_detail.dart';
import '../widgets/custom_button.dart';
import '../widgets/floating_nav_bar.dart';
import '../widgets/glass_card.dart';
import '../widgets/info_card.dart';
import '../widgets/portal_art.dart';
import '../widgets/project_tile.dart';
import '../widgets/section_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onServices,
    required this.onProjects,
  });

  final VoidCallback onServices;
  final VoidCallback onProjects;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _parallax = ValueNotifier<double>(0);
  static const _projectPreviews = [5, 6, 1];

  @override
  void dispose() {
    _parallax.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    return NotificationListener<ScrollUpdateNotification>(
      onNotification: (notification) {
        if (!reduced && notification.depth == 0) {
          _parallax.value = (notification.metrics.pixels / 14).clamp(0.0, 12.0);
        }
        return false;
      },
      child: SingleChildScrollView(
        key: const PageStorageKey('home'),
        padding: EdgeInsets.only(
          bottom: FloatingNavBar.scrollClearanceOf(context),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ValueListenableBuilder(
              valueListenable: _parallax,
              builder: (context, displacement, _) => CampusHero(
                title: context.tr('Welcome Back', 'أهلًا بعودتك'),
                subtitle: context.tr(
                  'Your Academic Journey\nat Al-Aqsa University',
                  'رحلتك الأكاديمية في جامعة الأقصى',
                ),
                scene: CampusScene.home,
                icon: Icons.school_rounded,
                parallax: displacement,
                action: CustomButton(
                  label: context.tr('Explore Services', 'استكشف الخدمات'),
                  primary: true,
                  compact: true,
                  icon: Icons.arrow_forward_rounded,
                  trailingIcon: true,
                  onPressed: widget.onServices,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(pageGutter, 17, pageGutter, 9),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SectionHeading(
                    title: context.tr('Quick Services', 'الخدمات السريعة'),
                    icon: Icons.bolt_rounded,
                  ),
                  const SizedBox(height: 9),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final wrap =
                          constraints.maxWidth < 310 ||
                          MediaQuery.textScalerOf(context).scale(12) > 16;
                      final cells = wrap ? 2 : 4;
                      const indices = [0, 3, 2, 4];
                      return Column(
                        children: [
                          for (
                            var start = 0;
                            start < indices.length;
                            start += cells
                          )
                            Padding(
                              padding: EdgeInsets.only(top: start == 0 ? 0 : 8),
                              child: IntrinsicHeight(
                                child: Row(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    for (
                                      var cell = 0;
                                      cell < cells;
                                      cell++
                                    ) ...[
                                      if (cell > 0) const SizedBox(width: 8),
                                      Expanded(
                                        child: _QuickServiceTile(
                                          index: indices[start + cell],
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 18),
                  SectionHeading(
                    title: context.tr(
                      'University Statistics',
                      'إحصاءات الجامعة',
                    ),
                    icon: Icons.bar_chart_rounded,
                    trailing: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 109),
                      child: Text(
                        context.tr('Illustrative figures', 'أرقام توضيحية'),
                        style: const TextStyle(
                          color: muted,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 9),
                  const _StatisticsBento(),
                  const SizedBox(height: 18),
                  SectionHeading(
                    title: context.tr('Student Projects', 'مشاريع الطلبة'),
                    icon: Icons.layers_rounded,
                    trailing: TextButton(
                      onPressed: widget.onProjects,
                      style: TextButton.styleFrom(
                        foregroundColor: warm,
                        minimumSize: const Size(34, 28),
                        padding: const EdgeInsets.symmetric(horizontal: 7),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                        textStyle: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      child: Text(context.tr('View All', 'عرض الكل')),
                    ),
                  ),
                  const SizedBox(height: 9),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final scale = MediaQuery.textScalerOf(context).scale(12);
                      final columns = scale > 16 || constraints.maxWidth < 300
                          ? 2
                          : 3;
                      return Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final (order, index) in _projectPreviews.indexed)
                            SizedBox(
                              width:
                                  (constraints.maxWidth - (columns - 1) * 8) /
                                  columns,
                              child: Reveal(
                                order: order,
                                child: ProjectTile(
                                  item: projects[index],
                                  compact: true,
                                  coverArt: 'home_${projects[index].id}',
                                  onTap: () => showCatalogDetail(
                                    context,
                                    projects[index],
                                    CatalogKind.project,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickServiceTile extends StatelessWidget {
  const _QuickServiceTile({required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    final service = services[index];
    return DepthTap(
      onTap: () => showCatalogDetail(context, service, CatalogKind.service),
      child: GlassCard(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        child: Column(
          children: [
            PortalArt(service.id, size: 43),
            const SizedBox(height: 3),
            Text(
              service.title.of(context),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: light,
                fontWeight: FontWeight.w800,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatisticsBento extends StatelessWidget {
  const _StatisticsBento();

  @override
  Widget build(BuildContext context) {
    Widget card(int index) => Reveal(
      order: index,
      child: InfoCard(
        stat: stats[index],
        large: index == 0,
        percent: index == 5,
      ),
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact =
            constraints.maxWidth < 316 ||
            MediaQuery.textScalerOf(context).scale(12) > 15;
        if (compact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              card(0),
              const SizedBox(height: 6),
              for (final pair in [
                [1, 2],
                [3, 4],
                [5],
              ])
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      for (final (index, item) in pair.indexed) ...[
                        if (index > 0) const SizedBox(width: 8),
                        Expanded(child: card(item)),
                      ],
                    ],
                  ),
                ),
            ],
          );
        }
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(flex: 5, child: card(0)),
              const SizedBox(width: 8),
              Expanded(
                flex: 9,
                child: Column(
                  children: [
                    for (final pair in [
                      [1, 2],
                      [4, 3],
                      [5],
                    ])
                      Padding(
                        padding: const EdgeInsets.only(bottom: 5),
                        child: Row(
                          children: [
                            for (final (index, id) in pair.indexed) ...[
                              if (index > 0) const SizedBox(width: 5),
                              Expanded(child: card(id)),
                            ],
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
