import 'package:material_ui/material_ui.dart';

import '../animations/portal_motion.dart';
import '../data/catalog.dart';
import '../l10n/portal_strings.dart';
import '../models/catalog_item.dart';
import '../theme/portal_theme.dart';
import '../widgets/portal_art.dart';
import '../widgets/project_tile.dart';
import '../widgets/catalog_detail.dart';

class ProjectsScreen extends StatefulWidget {
  const ProjectsScreen({super.key});

  @override
  State<ProjectsScreen> createState() => _ProjectsScreenState();
}

class _ProjectsScreenState extends State<ProjectsScreen> {
  ProjectCategory? _category;

  @override
  Widget build(BuildContext context) {
    final items = projects
        .where((project) => _category == null || _category == project.category)
        .toList();
    return NestedScrollView(
      headerSliverBuilder: (context, _) => [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 6, 14, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CampusHero(
                  title: context.tr('Student Projects', 'مشاريع الطلبة'),
                  subtitle: context.tr(
                    'Sample software engineering concepts',
                    'أفكار توضيحية في هندسة البرمجيات',
                  ),
                  icon: Icons.layers_rounded,
                  art: 'nesthire',
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 3,
                  children: [
                    for (final category in [null, ...ProjectCategory.values])
                      ChoiceChip(
                        label: Text(
                          category?.label.of(context) ??
                              context.tr('All', 'الكل'),
                        ),
                        selectedColor: emerald,
                        selected: category == _category,
                        onSelected: (_) => setState(() => _category = category),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
      body: ListView.builder(
        key: const PageStorageKey('projects'),
        padding: const EdgeInsets.fromLTRB(14, 0, 14, 110),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Reveal(
              key: ValueKey(item.id),
              order: index,
              child: ProjectTile(item: item, onTap: () => _open(context, item)),
            ),
          );
        },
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
