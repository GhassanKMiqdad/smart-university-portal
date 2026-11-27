import 'package:material_ui/material_ui.dart';

import '../data/catalog.dart';
import '../widgets/catalog_detail.dart';
import 'catalog_screen.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) =>
      const CatalogScreen(items: services, kind: CatalogKind.service);
}
