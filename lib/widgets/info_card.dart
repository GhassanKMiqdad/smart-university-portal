import 'package:material_ui/material_ui.dart';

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
          fontSize: large ? 27 : 14,
        ),
      ),
    );
    final caption = Text(
      name,
      textAlign: large ? TextAlign.center : TextAlign.start,
      style: type.bodySmall?.copyWith(
        color: large ? mint : ink,
        fontSize: large ? 11 : 9,
        letterSpacing: 0,
      ),
    );
    return Semantics(
      label: '$name, ${number(target)}',
      excludeSemantics: true,
      child: GlassCard(
        highlight: large,
        pale: !large,
        padding: const EdgeInsets.all(6),
        child: large
            ? Stack(
                clipBehavior: Clip.none,
                children: [
                  const Positioned(
                    left: -7,
                    right: -7,
                    bottom: -6,
                    child: PortalArt(
                      'home_students_city',
                      size: 23,
                      fit: BoxFit.fill,
                    ),
                  ),
                  ConstrainedBox(
                    constraints: const BoxConstraints(minHeight: 113),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 11),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          PortalArt(art, size: 58, width: 95),
                          value,
                          caption,
                        ],
                      ),
                    ),
                  ),
                ],
              )
            : Row(
                children: [
                  PortalArt(art, size: 24, width: 29),
                  const SizedBox(width: 3),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [value, caption],
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
