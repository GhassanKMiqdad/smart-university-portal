// CatalogScreen builds the technologies list and GridView in catalog_screen.dart.
import 'package:flutter/material.dart';

import '../data/catalog.dart';
import '../widgets/catalog_detail.dart';
import 'catalog_screen.dart';

class TechnologiesScreen extends StatelessWidget {
  const TechnologiesScreen({super.key});

  @override
  Widget build(BuildContext context) => CatalogScreen(
    items: [
      for (final index in [0, 1, 4, 5, 6, 7, 8, 9, 2, 3]) technologies[index],
    ],
    kind: CatalogKind.technology,
  );
}
