import 'package:material_ui/material_ui.dart';

import '../animations/portal_motion.dart';
import '../l10n/portal_strings.dart';
import '../models/catalog_item.dart';
import '../theme/portal_theme.dart';
import '../widgets/catalog_detail.dart';
import '../widgets/catalog_search.dart';
import '../widgets/glass_card.dart';
import '../widgets/portal_art.dart';
import '../widgets/service_card.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key, required this.items, required this.kind});

  final List<CatalogItem> items;
  final CatalogKind kind;

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final _search = TextEditingController();
  String _query = '';

  bool get _services => widget.kind == CatalogKind.service;

  void _filter(String query) =>
      setState(() => _query = TextPair.normalize(query));

  void _clear() {
    _search.clear();
    _filter('');
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.items.where((item) => item.matches(_query)).toList();
    return NestedScrollView(
      headerSliverBuilder: (context, _) => [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 6, 14, 12),
            child: Column(
              children: [
                CampusHero(
                  title: _services
                      ? context.tr('University Services', 'الخدمات الجامعية')
                      : context.tr('Technologies', 'التقنيات'),
                  subtitle: _services
                      ? context.tr(
                          'Your academic services in one place',
                          'خدماتك الأكاديمية في مكان واحد',
                        )
                      : context.tr(
                          'Core technologies for academic projects',
                          'التقنيات الأساسية للمشاريع الأكاديمية',
                        ),
                  icon: _services
                      ? Icons.grid_view_rounded
                      : Icons.code_rounded,
                  art: _services ? 'academic' : 'web',
                ),
                const SizedBox(height: 12),
                CatalogSearch(
                  controller: _search,
                  label: _services
                      ? context.tr('Search for a service…', 'ابحث عن خدمة…')
                      : context.tr(
                          'Search for a technology…',
                          'ابحث عن تقنية…',
                        ),
                  onChanged: _filter,
                  onClear: _clear,
                ),
              ],
            ),
          ),
        ),
      ],
      body: items.isEmpty
          ? ListView(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 108),
              children: [EmptyCatalog(onClear: _clear)],
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
                final columns = scale > 1.20 || constraints.maxWidth < 350
                    ? 1
                    : constraints.maxWidth > 620
                    ? 3
                    : 2;
                final extent =
                    (_services ? 162.0 : 131.0) +
                    (scale - 1).clamp(0.0, 3.0) * 125;
                return GridView.builder(
                  key: PageStorageKey(widget.kind),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.fromLTRB(14, 1, 14, 110),
                  itemCount: items.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    mainAxisExtent: extent,
                  ),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    void open() =>
                        showCatalogDetail(context, item, widget.kind);
                    return Reveal(
                      key: ValueKey(item.id),
                      order: index,
                      child: _services
                          ? ServiceCard(item: item, onOpen: open)
                          : _TechnologyCard(item: item, onOpen: open),
                    );
                  },
                );
              },
            ),
    );
  }
}

class _TechnologyCard extends StatelessWidget {
  const _TechnologyCard({required this.item, required this.onOpen});

  final CatalogItem item;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return DepthTap(
      onTap: onOpen,
      child: GlassCard(
        padding: const EdgeInsets.all(9),
        highlight: true,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Row(
                children: [
                  PortalArt(item.id, size: 44),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      item.title.of(context),
                      style: text.titleMedium?.copyWith(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),
            Text(
              item.description.of(context),
              style: text.bodySmall?.copyWith(color: mint),
            ),
            const SizedBox(height: 2),
          ],
        ),
      ),
    );
  }
}
