import 'package:material_ui/material_ui.dart';

import '../animations/portal_motion.dart';
import '../theme/portal_theme.dart';

class PortalArt extends StatelessWidget {
  const PortalArt(this.id, {super.key, this.size = 88, this.floating = false});

  final String id;
  final double size;
  final bool floating;

  @override
  Widget build(BuildContext context) {
    final art = Image.asset(
      'assets/illustrations/$id.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      excludeFromSemantics: true,
    );
    return floating ? FloatingArt(child: art) : art;
  }
}

class CampusHero extends StatelessWidget {
  const CampusHero({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.art,
    this.action,
    this.footer,
    this.parallax = 0,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final String art;
  final Widget? action;
  final Widget? footer;
  final double parallax;

  @override
  Widget build(BuildContext context) {
    final typography = Theme.of(context).textTheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final artWidth = (width * .57).clamp(145.0, 330.0);
        final reduced = MediaQuery.disableAnimationsOf(context);
        return ClipRRect(
          borderRadius: BorderRadius.circular(23),
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xff5d9a7d)),
              borderRadius: BorderRadius.circular(23),
              gradient: const LinearGradient(
                colors: [
                  Color(0xff062c24),
                  Color(0xff0c5347),
                  Color(0xff227a65),
                ],
                begin: Alignment.bottomLeft,
                end: Alignment.topRight,
              ),
            ),
            child: Stack(
              children: [
                SizedBox(width: width),
                PositionedDirectional(
                  end: -artWidth * .12,
                  bottom: reduced ? 3 : 3 - parallax,
                  width: artWidth,
                  child: Opacity(
                    opacity: art == 'campus' ? 1 : .78,
                    child: PortalArt('campus', size: artWidth),
                  ),
                ),
                if (art != 'campus')
                  PositionedDirectional(
                    end: artWidth * .22,
                    bottom: -12,
                    child: PortalArt(art, size: artWidth * .65, floating: true),
                  ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: AlignmentDirectional.centerStart,
                          end: AlignmentDirectional.centerEnd,
                          colors: [
                            deep,
                            deep.withValues(alpha: .89),
                            deep.withValues(alpha: 0),
                          ],
                          stops: const [0, .40, .80],
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: CustomPaint(painter: _HeroSweep()),
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 13, 12, 17),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: 135,
                      maxWidth: width * .61,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(icon, color: warm, size: 23),
                        const SizedBox(height: 4),
                        Text(
                          title,
                          style: typography.headlineLarge?.copyWith(
                            color: warm,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: typography.bodySmall?.copyWith(color: mint),
                        ),
                        if (action != null) ...[
                          const SizedBox(height: 8),
                          action!,
                        ],
                        if (footer != null) ...[
                          const SizedBox(height: 5),
                          footer!,
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _HeroSweep extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height - 9;
    final path = Path()
      ..moveTo(0, y - 6)
      ..cubicTo(
        size.width * .32,
        y + 26,
        size.width * .65,
        y - 22,
        size.width,
        y,
      );
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 9
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9)
        ..color = gold.withValues(alpha: .54),
    );
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.3
        ..shader = const LinearGradient(
          colors: [Colors.transparent, gold, warm, Colors.transparent],
        ).createShader(Offset.zero & size),
    );
  }

  @override
  bool shouldRepaint(covariant _HeroSweep oldDelegate) => false;
}
