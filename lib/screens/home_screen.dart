import 'package:flutter/material.dart';

import '../data/catalog.dart';
import '../theme/portal_theme.dart';
import '../widgets/floating_nav_bar.dart';
import '../widgets/info_card.dart';
import '../widgets/portal_art.dart';
import '../widgets/section_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    key: const PageStorageKey('home'),
    padding: EdgeInsets.only(bottom: FloatingNavBar.scrollClearanceOf(context)),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const CampusHero(
          title: 'Welcome Back',
          subtitle: 'Your Academic Journey\nat Al-Aqsa University',
          scene: CampusScene.home,
          icon: Icons.school_rounded,
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(pageGutter, 17, pageGutter, 9),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SectionHeading(
                title: 'University Statistics',
                icon: Icons.bar_chart_rounded,
                trailing: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 109),
                  child: const Text(
                    'Illustrative figures',
                    style: TextStyle(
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
  );
}

class _StatisticsBento extends StatelessWidget {
  const _StatisticsBento();

  @override
  Widget build(BuildContext context) {
    Widget card(int index) =>
        InfoCard(stat: stats[index], large: index == 0, percent: index == 5);
    Widget smallCards(bool compact) => Column(
      children: [
        for (final group in [
          [1, 2],
          compact ? [3, 4] : [4, 3],
          [5],
        ])
          Padding(
            padding: EdgeInsets.only(bottom: compact ? 6 : 5),
            child: Row(
              children: [
                for (final (position, index) in group.indexed) ...[
                  if (position > 0) SizedBox(width: compact ? 8 : 5),
                  Expanded(child: card(index)),
                ],
              ],
            ),
          ),
      ],
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact =
            constraints.maxWidth < 316 ||
            MediaQuery.textScalerOf(context).scale(12) > 15;
        if (compact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [card(0), const SizedBox(height: 6), smallCards(true)],
          );
        }

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(flex: 5, child: card(0)),
              const SizedBox(width: 8),
              Expanded(flex: 9, child: smallCards(false)),
            ],
          ),
        );
      },
    );
  }
}
