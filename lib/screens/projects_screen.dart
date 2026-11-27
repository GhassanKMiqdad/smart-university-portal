import 'package:material_ui/material_ui.dart';

import '../animations/portal_motion.dart';
import '../data/catalog.dart';
import '../l10n/portal_strings.dart';
import '../models/catalog_item.dart';
import '../theme/portal_theme.dart';
import '../widgets/portal_art.dart';
import '../widgets/glass_card.dart';
import '../widgets/project_tile.dart';
import '../widgets/catalog_detail.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  ProjectCategory? _category;
  final _saved = <String>{};

  @override
  Widget build(BuildContext context) {
    final items = projects
        .where((project) => _category == null || _category == project.category)
        .toList();
    return NestedScrollView(
      headerSliverBuilder: (context, _) => [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CampusHero(
                  title: context.tr('Student Projects', 'مشاريع الطلبة'),
                  subtitle: context.tr(
                    'Sample Projects for\nSoftware Engineering Students',
                    'أفكار توضيحية في هندسة البرمجيات',
                  ),
                  icon: Icons.layers_rounded,
                  art: 'projects_hero',
                ),
                const SizedBox(height: 5),
                const _ProjectOverview(),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  child: Wrap(
                    spacing: 4,
                    runSpacing: 3,
                    children: [
                      for (final category in [null, ...ProjectCategory.values])
                        ChoiceChip(
                          label: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                _filterIcon(category),
                                size: 11,
                                color: category == _category ? warm : mint,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                category?.label.of(context) ??
                                    context.tr('All', 'الكل'),
                              ),
                            ],
                          ),
                          backgroundColor: const Color(0xff145452),
                          selectedColor: const Color(0xff084a33),
                          side: BorderSide(
                            color: category == _category
                                ? warm
                                : const Color(0xff69b5a4),
                          ),
                          elevation: category == _category ? 4 : 1,
                          shadowColor: const Color(0xff58a38b),
                          selectedShadowColor: warm,
                          labelStyle: const TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                          ),
                          visualDensity: VisualDensity.compact,
                          padding: EdgeInsets.zero,
                          labelPadding: const EdgeInsets.symmetric(
                            horizontal: 6,
                          ),
                          showCheckmark: false,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                          shape: const StadiumBorder(),
                          selected: category == _category,
                          onSelected: (_) =>
                              setState(() => _category = category),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
      body: LayoutBuilder(
        builder: (context, constraints) {
          final two =
              constraints.maxWidth >= 350 &&
              MediaQuery.textScalerOf(context).scale(12) <= 14.4;
          final columns = two ? 2 : 1;
          return ListView.builder(
            key: const PageStorageKey('projects'),
            padding: const EdgeInsets.fromLTRB(14, 0, 14, 93),
            itemCount: (items.length / columns).ceil(),
            itemBuilder: (context, row) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var column = 0; column < columns; column++) ...[
                    if (column > 0) const SizedBox(width: 6),
                    Expanded(
                      child: row * columns + column < items.length
                          ? _tile(context, items[row * columns + column], two)
                          : const SizedBox(),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  IconData _filterIcon(ProjectCategory? category) => switch (category) {
    null => Icons.grid_view_rounded,
    ProjectCategory.mobile => Icons.phone_android,
    ProjectCategory.web => Icons.language_rounded,
    ProjectCategory.ai => Icons.memory_rounded,
    ProjectCategory.data => Icons.storage_rounded,
    ProjectCategory.others => Icons.more_horiz_rounded,
  };

  Widget _tile(BuildContext context, CatalogItem item, bool dense) {
    final index = projects.indexOf(item);
    return Reveal(
      key: ValueKey(item.id),
      order: index,
      child: ProjectTile(
        item: item,
        dense: dense,
        number: index + 1,
        saved: _saved.contains(item.id),
        onSave: () => setState(() {
          if (!_saved.add(item.id)) _saved.remove(item.id);
        }),
        onTap: () => _open(context, item),
      ),
    );
  }

  void _open(BuildContext context, CatalogItem item) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: reduced
            ? Duration.zero
            : const Duration(milliseconds: 450),
        reverseTransitionDuration: reduced
            ? Duration.zero
            : const Duration(milliseconds: 350),
        pageBuilder: (context, _, _) => Scaffold(
          appBar: AppBar(title: Text(item.title.of(context))),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(22),
              children: [
                Center(
                  child: Hero(
                    tag: 'project-${item.id}',
                    child: PortalArt(item.id, size: 220),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  context.tr('Sample project concept', 'فكرة مشروع توضيحية'),
                  style: const TextStyle(color: warm),
                ),
                const SizedBox(height: 8),
                Text(item.detail.of(context)),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final tag in item.tags)
                      Chip(label: Text(tagLabel(context, tag))),
                  ],
                ),
              ],
            ),
          ),
        ),
        transitionsBuilder: (context, animation, _, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }
}

class _ProjectOverview extends StatelessWidget {
  const _ProjectOverview();

  @override
  Widget build(BuildContext context) {
    final stats = [
      (
        Icons.rocket_launch_outlined,
        projects.length,
        context.tr('Projects', 'مشاريع'),
      ),
      (
        Icons.filter_alt_outlined,
        ProjectCategory.values.length,
        context.tr('Categories', 'فئات'),
      ),
      (Icons.code, technologies.length, context.tr('Technologies', 'تقنيات')),
      (
        Icons.sell_outlined,
        projects.expand((item) => item.tags).toSet().length,
        context.tr('Tags', 'وسوم'),
      ),
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: Row(
        children: [
          for (final (index, (icon, value, label)) in stats.indexed) ...[
            if (index > 0) const SizedBox(width: 5),
            Expanded(
              child: GlassCard(
                highlight: true,
                padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 4),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, color: warm, size: 14),
                    const SizedBox(width: 3),
                    Flexible(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '$value',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            label,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 8, height: 1.12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
