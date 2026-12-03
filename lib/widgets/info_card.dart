import 'package:flutter/material.dart';

import '../l10n/portal_strings.dart';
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

  final (TextPair, int, String) stat;
  final bool large;
  final bool percent;

  @override
  Widget build(BuildContext context) {
    final (label, target, art) = stat;
    final name = label.of(context);
    final type = Theme.of(context).textTheme;
    final color = large ? light : ink;
    String number(int value) =>
        '${MaterialLocalizations.of(context).formatDecimal(value)}${percent ? context.tr('%', '٪') : ''}';
    final value = TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: target.toDouble()),
      duration: MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : const Duration(milliseconds: 1800),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) => Text(
        number(value.round()),
        style: (large ? type.headlineLarge : type.titleMedium)?.copyWith(
          color: color,
          height: 1.05,
          fontSize: large ? 32 : 16,
        ),
      ),
    );
    final caption = Text(
      name,
      textAlign: large ? TextAlign.center : TextAlign.start,
      style: type.bodySmall?.copyWith(
        color: large ? mint : ink,
        fontSize: large ? 12 : 11,
        letterSpacing: 0,
      ),
    );
    return Semantics(
      label: '$name, ${number(target)}',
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
