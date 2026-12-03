// CatalogScreen builds the services list and GridView in catalog_screen.dart.
import 'package:flutter/material.dart';

import '../data/catalog.dart';
import '../widgets/catalog_detail.dart';
import 'catalog_screen.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) => CatalogScreen(
    items: [
      for (final index in [0, 3, 2, 4, 1, 5, 7, 6]) services[index],
    ],
    kind: CatalogKind.service,
  );
}
