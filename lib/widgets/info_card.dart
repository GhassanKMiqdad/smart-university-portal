import 'package:flutter/material.dart';

import '../theme/portal_theme.dart';
import 'glass_card.dart';
import 'portal_art.dart';

class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.stat,
    this.large = false,
    this.percent = false,
  });

  final (String, int, String) stat;
  final bool large;
  final bool percent;

  @override
  Widget build(BuildContext context) {
    final (label, total, art) = stat;
    final type = Theme.of(context).textTheme;
    final number =
        '${MaterialLocalizations.of(context).formatDecimal(total)}${percent ? '%' : ''}';
    final value = Text(
      number,
      style: (large ? type.headlineLarge : type.titleMedium)?.copyWith(
        color: large ? light : ink,
        height: 1.05,
        fontSize: large ? 32 : 16,
      ),
    );
    final caption = Text(
      label,
      textAlign: large ? TextAlign.center : TextAlign.start,
      style: type.bodySmall?.copyWith(
        color: large ? mint : ink,
        fontSize: large ? 12 : 11,
        letterSpacing: 0,
      ),
    );
    return Semantics(
      label: '$label, $number',
      excludeSemantics: true,
      child: GlassCard(
        highlight: large,
        pale: !large,
        padding: const EdgeInsets.all(9),
        child: large
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  PortalArt(art, size: 70, width: 100),
                  const SizedBox(height: 5),
                  value,
                  const SizedBox(height: 3),
                  caption,
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      PortalArt(art, size: 23, width: 25),
                      const SizedBox(width: 6),
                      Flexible(child: value),
                    ],
                  ),
                  const SizedBox(height: 2),
                  caption,
                ],
              ),
      ),
    );
  }
}
