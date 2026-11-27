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
    required this.onTechnologies,
  });

  final VoidCallback onServices;
  final VoidCallback onProjects;
  final VoidCallback onTechnologies;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _parallax = ValueNotifier<double>(0);
  int _spotlightPage = 0;
  int _projectsPage = 0;

  static const _projectPreviews = [
    [5, 6, 1],
    [0, 2, 3],
    [4, 8, 9],
  ];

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
              builder: (context, displacement, _) {
                final highlights = [
                  (
                    context.tr('Welcome Back', 'أهلًا بعودتك'),
                    context.tr(
                      'Your Academic Journey\nat Al-Aqsa University',
                      'رحلتك الأكاديمية في جامعة الأقصى',
                    ),
                    context.tr('Explore Services', 'استكشف الخدمات'),
                    context.tr('Campus spotlight', 'لمحة عن الجامعة'),
                    'campus',
                    Icons.school_rounded,
                    widget.onServices,
                  ),
                  (
                    context.tr('Student Projects', 'مشاريع الطلبة'),
                    context.tr(
                      'Explore ten student project concepts',
                      'استكشف عشر أفكار لمشاريع الطلبة',
                    ),
                    context.tr('Explore Projects', 'استكشف المشاريع'),
                    context.tr('Projects spotlight', 'لمحة عن المشاريع'),
                    'ai_learning',
                    Icons.layers_rounded,
                    widget.onProjects,
                  ),
                  (
                    context.tr('Campus Technologies', 'تقنيات الجامعة'),
                    context.tr(
                      'Explore ten core technologies',
                      'استكشف عشر تقنيات أساسية',
                    ),
                    context.tr('Explore Technologies', 'استكشف التقنيات'),
                    context.tr('Technology spotlight', 'لمحة عن التقنيات'),
                    'technologies_hero',
                    Icons.code_rounded,
                    widget.onTechnologies,
                  ),
                ];
                final (title, subtitle, actionLabel, _, artwork, icon, onOpen) =
                    highlights[_spotlightPage];
                return CampusHero(
                  title: title,
                  subtitle: subtitle,
                  art: artwork,
                  icon: icon,
                  parallax: displacement,
                  action: CustomButton(
                    label: actionLabel,
                    primary: true,
                    compact: true,
                    icon: Icons.arrow_forward_rounded,
                    onPressed: onOpen,
                  ),
                  footer: _PageDots(
                    labels: [for (final highlight in highlights) highlight.$4],
                    current: _spotlightPage,
                    onSelected: (index) =>
                        setState(() => _spotlightPage = index),
                    active: warm,
                    inactive: mint,
                  ),
                );
              },
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 1),
                  SectionHeading(
                    title: context.tr('Quick Services', 'الخدمات السريعة'),
                    icon: Icons.bolt_rounded,
                  ),
                  const SizedBox(height: 4),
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
                                      PortalArt(services[index].id, size: 43),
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
                  const SizedBox(height: 7),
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
                        minimumSize: const Size(34, 28),
                        padding: const EdgeInsets.symmetric(horizontal: 7),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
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
                          for (final (order, index)
                              in _projectPreviews[_projectsPage].indexed)
                            SizedBox(
                              width:
                                  (constraints.maxWidth - (columns - 1) * 8) /
                                  columns,
                              child: Reveal(
                                order: order,
                                child: ProjectTile(
                                  item: projects[index],
                                  compact: true,
                                  coverArt: _projectsPage == 0
                                      ? 'home_${projects[index].id}'
                                      : null,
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
                  Center(
                    child: _PageDots(
                      labels: [
                        for (var i = 1; i <= _projectPreviews.length; i++)
                          context.tr(
                            'Project previews $i',
                            'معاينة المشاريع $i',
                          ),
                      ],
                      current: _projectsPage,
                      onSelected: (index) =>
                          setState(() => _projectsPage = index),
                      active: emerald,
                      inactive: const Color(0xff569185),
                    ),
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

class _PageDots extends StatelessWidget {
  const _PageDots({
    required this.labels,
    required this.current,
    required this.onSelected,
    required this.active,
    required this.inactive,
  });

  final List<String> labels;
  final int current;
  final ValueChanged<int> onSelected;
  final Color active;
  final Color inactive;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      for (final (index, label) in labels.indexed)
        IconButton(
          tooltip: label,
          isSelected: index == current,
          padding: EdgeInsets.zero,
          visualDensity: VisualDensity.compact,
          constraints: const BoxConstraints(minWidth: 23, minHeight: 26),
          onPressed: () => onSelected(index),
          icon: Icon(
            Icons.circle,
            color: inactive.withValues(alpha: .65),
            size: 7,
          ),
          selectedIcon: Icon(Icons.circle, color: active, size: 8),
        ),
    ],
  );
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
