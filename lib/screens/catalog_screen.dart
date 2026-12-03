import 'package:flutter/material.dart';

import '../animations/portal_motion.dart';
import '../l10n/portal_strings.dart';
import '../models/catalog_item.dart';
import '../theme/portal_theme.dart';
import '../widgets/catalog_detail.dart';
import '../widgets/catalog_search.dart';
import '../widgets/floating_nav_bar.dart';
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
  bool _alphabetical = false;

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
    if (_alphabetical) {
      items.sort(
        (first, second) =>
            first.title.of(context).compareTo(second.title.of(context)),
      );
    }
    return NestedScrollView(
      headerSliverBuilder: (context, _) => [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Column(
              children: [
                CampusHero(
                  title: _services
                      ? context.tr('University Services', 'الخدمات الجامعية')
                      : context.tr('Technologies', 'التقنيات'),
                  subtitle: _services
                      ? context.tr(
                          'All Your Academic Needs\nin One Place',
                          'خدماتك الأكاديمية في مكان واحد',
                        )
                      : context.tr(
                          'The Core Technologies of\nOur Academic Projects',
                          'التقنيات الأساسية للمشاريع الأكاديمية',
                        ),
                  icon: _services
                      ? Icons.grid_view_rounded
                      : Icons.code_rounded,
                  art: _services ? 'services_hero' : 'technologies_hero',
                ),
                const SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: Row(
                    children: [
                      Expanded(
                        child: CatalogSearch(
                          controller: _search,
                          label: _services
                              ? context.tr(
                                  'Search for a service…',
                                  'ابحث عن خدمة…',
                                )
                              : context.tr(
                                  'Search for a technology…',
                                  'ابحث عن تقنية…',
                                ),
                          onChanged: _filter,
                          onClear: _clear,
                        ),
                      ),
                      const SizedBox(width: 5),
                      PopupMenuButton<bool>(
                        tooltip: context.tr('Sort results', 'ترتيب النتائج'),
                        onSelected: (value) =>
                            setState(() => _alphabetical = value),
                        itemBuilder: (context) => [
                          CheckedPopupMenuItem(
                            value: false,
                            checked: !_alphabetical,
                            child: Text(
                              context.tr(
                                'Recommended order',
                                'الترتيب المقترح',
                              ),
                            ),
                          ),
                          CheckedPopupMenuItem(
                            value: true,
                            checked: _alphabetical,
                            child: Text(
                              context.tr(
                                'Alphabetical order',
                                'الترتيب الأبجدي',
                              ),
                            ),
                          ),
                        ],
                        child: const GlassCard(
                          padding: EdgeInsets.symmetric(
                            horizontal: 9,
                            vertical: 7,
                          ),
                          child: Icon(
                            Icons.tune_rounded,
                            size: 18,
                            color: light,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
      body: items.isEmpty
          ? ListView(
              padding: EdgeInsets.fromLTRB(
                14,
                0,
                14,
                FloatingNavBar.scrollClearanceOf(context),
              ),
              children: [EmptyCatalog(onClear: _clear)],
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
                final columns = scale > 1.20 || constraints.maxWidth < 355
                    ? 1
                    : constraints.maxWidth > 620
                    ? 3
                    : 2;
                final extent =
                    (_services ? 87.0 : 70.0) +
                    (scale - 1).clamp(0.0, 3.0) * 145;
                return GridView.builder(
                  key: PageStorageKey(widget.kind),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: EdgeInsets.fromLTRB(
                    14,
                    0,
                    14,
                    FloatingNavBar.scrollClearanceOf(context),
                  ),
                  itemCount: items.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: 7,
                    mainAxisSpacing: 7,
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
    return DepthTap(
      onTap: onOpen,
      child: GlassCard(
        padding: const EdgeInsetsDirectional.fromSTEB(3, 2, 6, 2),
        highlight: true,
        child: Row(
          children: [
            PortalArt(item.id, size: 59, width: 69),
            const SizedBox(width: 4),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title.of(context),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      height: 1.05,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Flexible(
                    child: Text(
                      item.description.of(context),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 9.5,
                        height: 1.15,
                        color: light,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
