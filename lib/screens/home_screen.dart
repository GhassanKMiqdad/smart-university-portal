import 'package:material_ui/material_ui.dart';

import '../animations/portal_motion.dart';
import '../data/catalog.dart';
import '../l10n/portal_strings.dart';
import '../theme/portal_theme.dart';
import '../widgets/catalog_detail.dart';
import '../widgets/custom_button.dart';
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
  bool _secondHero = false;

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
        padding: const EdgeInsets.only(bottom: 82),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ValueListenableBuilder(
              valueListenable: _parallax,
              builder: (context, displacement, _) => CampusHero(
                title: _secondHero
                    ? context.tr('Student Projects', 'مشاريع الطلبة')
                    : context.tr('Welcome Back', 'أهلًا بعودتك'),
                subtitle: _secondHero
                    ? context.tr(
                        'Explore ten student project concepts',
                        'استكشف عشر أفكار لمشاريع الطلبة',
                      )
                    : context.tr(
                        'Your academic journey at Al-Aqsa University',
                        'رحلتك الأكاديمية في جامعة الأقصى',
                      ),
                icon: _secondHero ? Icons.layers_rounded : Icons.school_rounded,
                art: _secondHero ? 'ai_learning' : 'campus',
                parallax: displacement,
                action: CustomButton(
                  label: _secondHero
                      ? context.tr('Explore Projects', 'استكشف المشاريع')
                      : context.tr('Explore Services', 'استكشف الخدمات'),
                  primary: true,
                  compact: true,
                  icon: Icons.arrow_forward_rounded,
                  onPressed: _secondHero
                      ? widget.onProjects
                      : widget.onServices,
                ),
                footer: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (final slide in [false, true])
                      IconButton(
                        tooltip: slide
                            ? context.tr(
                                'Projects spotlight',
                                'لمحة عن المشاريع',
                              )
                            : context.tr('Campus spotlight', 'لمحة عن الجامعة'),
                        isSelected: slide == _secondHero,
                        padding: EdgeInsets.zero,
                        visualDensity: VisualDensity.compact,
                        constraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 30,
                        ),
                        iconSize: 8,
                        onPressed: () => setState(() => _secondHero = slide),
                        icon: const Icon(
                          Icons.circle_outlined,
                          color: mint,
                          size: 7,
                        ),
                        selectedIcon: const Icon(
                          Icons.circle,
                          color: warm,
                          size: 7,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 4),
                  SectionHeading(
                    title: context.tr('Quick Services', 'الخدمات السريعة'),
                    icon: Icons.bolt_rounded,
                  ),
                  const SizedBox(height: 6),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final wrap =
                          constraints.maxWidth < 310 ||
                          MediaQuery.textScalerOf(context).scale(12) > 16;
                      final cells = wrap ? 2 : 4;
                      final width =
                          (constraints.maxWidth - (cells - 1) * 8) / cells;
                      return Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final index in [0, 3, 2, 4])
                            SizedBox(
                              width: width,
                              child: DepthTap(
                                onTap: () => showCatalogDetail(
                                  context,
                                  services[index],
                                  CatalogKind.service,
                                ),
                                child: GlassCard(
                                  pale: true,
                                  tint: const Color(0xff84c9b7),
                                  highlight: true,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                    vertical: 3,
                                  ),
                                  child: Column(
                                    children: [
                                      PortalArt(services[index].id, size: 46),
                                      Text(
                                        services[index].title.of(context),
                                        textAlign: TextAlign.center,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: ink,
                                              fontWeight: FontWeight.w800,
                                              fontSize: 11,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  SectionHeading(
                    title: context.tr(
                      'University Statistics',
                      'إحصاءات الجامعة',
                    ),
                    icon: Icons.bar_chart_rounded,
                    darkText: true,
                    trailing: Flexible(
                      child: Text(
                        context.tr('Illustrative figures', 'أرقام توضيحية'),
                        style: const TextStyle(
                          color: ink,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 5),
                  const _StatisticsBento(),
                  const SizedBox(height: 10),
                  SectionHeading(
                    title: context.tr('Student Projects', 'مشاريع الطلبة'),
                    icon: Icons.layers_rounded,
                    darkText: true,
                    trailing: TextButton(
                      onPressed: widget.onProjects,
                      style: TextButton.styleFrom(
                        foregroundColor: emerald,
                        visualDensity: VisualDensity.compact,
                        textStyle: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      child: Text(context.tr('View All', 'عرض الكل')),
                    ),
                  ),
                  const SizedBox(height: 4),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final scale = MediaQuery.textScalerOf(context).scale(12);
                      final columns = scale > 18 ? 2 : 3;
                      return Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final (order, index) in [5, 6, 1].indexed)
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
                        if (index > 0) const SizedBox(width: 6),
                        Expanded(child: card(item)),
                      ],
                    ],
                  ),
                ),
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 5, child: card(0)),
            const SizedBox(width: 6),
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
        );
      },
    );
  }
}
