import 'package:flutter/material.dart';

import '../animations/portal_motion.dart';
import '../data/catalog.dart';
import '../l10n/portal_strings.dart';
import '../theme/portal_theme.dart';
import '../widgets/floating_nav_bar.dart';
import '../widgets/info_card.dart';
import '../widgets/portal_art.dart';
import '../widgets/section_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _parallax = ValueNotifier<double>(0);

  @override
  void dispose() {
    _parallax.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    return NotificationListener<ScrollUpdateNotification>(
      onNotification: (notification) {
        if (!reduced && notification.depth == 0) {
          _parallax.value = (notification.metrics.pixels / 14).clamp(0.0, 12.0);
        }
        return false;
      },
      child: SingleChildScrollView(
        key: const PageStorageKey('home'),
        padding: EdgeInsets.only(
          bottom: FloatingNavBar.scrollClearanceOf(context),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ValueListenableBuilder(
              valueListenable: _parallax,
              builder: (context, displacement, _) => CampusHero(
                title: context.tr('Welcome Back', 'أهلًا بعودتك'),
                subtitle: context.tr(
                  'Your Academic Journey\nat Al-Aqsa University',
                  'رحلتك الأكاديمية في جامعة الأقصى',
                ),
                scene: CampusScene.home,
                icon: Icons.school_rounded,
                parallax: displacement,
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(pageGutter, 17, pageGutter, 9),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SectionHeading(
                    title: context.tr(
                      'University Statistics',
                      'إحصاءات الجامعة',
                    ),
                    icon: Icons.bar_chart_rounded,
                    trailing: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 109),
                      child: Text(
                        context.tr('Illustrative figures', 'أرقام توضيحية'),
                        style: const TextStyle(
                          color: muted,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 9),
                  const _StatisticsBento(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatisticsBento extends StatelessWidget {
  const _StatisticsBento();

  @override
  Widget build(BuildContext context) {
    Widget card(int index) => Reveal(
      order: index,
      child: InfoCard(
        stat: stats[index],
        large: index == 0,
        percent: index == 5,
      ),
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact =
            constraints.maxWidth < 316 ||
            MediaQuery.textScalerOf(context).scale(12) > 15;
        if (compact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              card(0),
              const SizedBox(height: 6),
              for (final pair in [
                [1, 2],
                [3, 4],
                [5],
              ])
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Row(
                    children: [
                      for (final (index, item) in pair.indexed) ...[
                        if (index > 0) const SizedBox(width: 8),
                        Expanded(child: card(item)),
                      ],
                    ],
                  ),
                ),
            ],
          );
        }
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(flex: 5, child: card(0)),
              const SizedBox(width: 8),
              Expanded(
                flex: 9,
                child: Column(
                  children: [
                    for (final pair in [
                      [1, 2],
                      [4, 3],
                      [5],
                    ])
                      Padding(
                        padding: const EdgeInsets.only(bottom: 5),
                        child: Row(
                          children: [
                            for (final (index, id) in pair.indexed) ...[
                              if (index > 0) const SizedBox(width: 5),
                              Expanded(child: card(id)),
                            ],
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
