import 'package:flutter/material.dart';

import '../animations/portal_motion.dart';
import '../data/catalog.dart';
import '../l10n/portal_strings.dart';
import '../models/catalog_item.dart';
import '../theme/portal_theme.dart';
import '../widgets/portal_art.dart';
import '../widgets/floating_nav_bar.dart';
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
            padding: EdgeInsets.fromLTRB(
              14,
              0,
              14,
              FloatingNavBar.scrollClearanceOf(context),
            ),
            itemCount: (items.length / columns).ceil(),
            itemBuilder: (context, row) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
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
        onTap: () => showCatalogDetail(context, item, CatalogKind.project),
      ),
    );
  }
}
