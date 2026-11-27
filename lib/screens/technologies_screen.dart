import 'package:material_ui/material_ui.dart';

import '../data/catalog.dart';
import '../widgets/catalog_detail.dart';
import 'catalog_screen.dart';

class TechnologiesScreen extends StatelessWidget {
  const TechnologiesScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      const CatalogScreen(items: technologies, kind: CatalogKind.technology);
}
