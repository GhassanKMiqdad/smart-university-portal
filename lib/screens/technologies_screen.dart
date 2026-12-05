// CatalogScreen builds the technologies list and GridView in catalog_screen.dart.
import 'package:flutter/material.dart';

import '../data/catalog.dart';
import '../widgets/portal_art.dart';
import 'catalog_screen.dart';

class TechnologiesScreen extends StatelessWidget {
  const TechnologiesScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      const CatalogScreen(items: technologies, scene: CampusScene.technologies);
}
