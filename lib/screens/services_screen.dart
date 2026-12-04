// CatalogScreen builds the services list and GridView in catalog_screen.dart.
import 'package:flutter/material.dart';

import '../data/catalog.dart';
import '../widgets/portal_art.dart';
import 'catalog_screen.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      const CatalogScreen(items: services, scene: CampusScene.services);
}
