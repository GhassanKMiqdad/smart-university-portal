import 'package:flutter/material.dart';

import '../animations/portal_motion.dart';
import '../data/catalog.dart';
import '../l10n/portal_strings.dart';
import '../theme/portal_theme.dart';
import '../widgets/floating_nav_bar.dart';
import '../widgets/portal_art.dart';
import '../widgets/project_tile.dart';

class ProjectsScreen extends StatelessWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context) => ListView.separated(
    key: const PageStorageKey('projects'),
    padding: EdgeInsets.only(bottom: FloatingNavBar.scrollClearanceOf(context)),
    itemCount: projects.length + 1,
    separatorBuilder: (_, _) => const SizedBox(height: 10),
    itemBuilder: (context, index) {
      if (index == 0) {
        return CampusHero(
          title: context.tr('Student Projects', 'مشاريع الطلبة'),
          subtitle: context.tr(
            'Sample student projects',
            'نماذج لمشاريع الطلبة',
          ),
          icon: Icons.layers_outlined,
          scene: CampusScene.projects,
        );
      }
      final item = projects[index - 1];
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: pageGutter),
        child: Reveal(
          key: ValueKey(item.id),
          order: index,
          child: ProjectTile(item: item),
        ),
      );
    },
  );
}
