import 'package:material_ui/material_ui.dart';

import '../animations/portal_motion.dart';
import '../theme/portal_theme.dart';
import 'university_mark.dart';

const _referenceArt = {
  'academic',
  'services_hero',
  'projects_hero',
  'home_commerce',
  'home_library_project',
  'home_vision',
  'home_students',
  'home_students_city',
  'home_courses',
  'home_departments',
  'home_labs',
  'home_instructors',
  'home_graduation',
  'ai_learning',
  'campus',
  'certificates',
  'commerce',
  'cowork',
  'dart',
  'exams',
  'finance',
  'flutter',
  'goalzone',
  'java',
  'learning',
  'leaves_bottom',
  'leaves_side',
  'leaves_top',
  'library',
  'library_project',
  'nesthire',
  'portal',
  'python',
  'registration',
  'sofra',
  'splash_campus',
  'splash_upper_ribbons',
  'splash_lower_ribbons',
  'splash_cap',
  'splash_book',
  'vision',
  'technologies_hero',
};

const _neonArt = {
  'advising',
  'ai',
  'cloud',
  'complaints',
  'cybersecurity',
  'database',
  'networking',
  'scholarships',
  'web',
};

class PortalArt extends StatelessWidget {
  const PortalArt(
    this.id, {
    super.key,
    this.size = 88,
    this.floating = false,
    this.width,
    this.fit = BoxFit.contain,
    this.mirror = false,
  });

  final String id;
  final double size;
  final bool floating;
  final double? width;
  final BoxFit fit;
  final bool mirror;

  @override
  Widget build(BuildContext context) {
    final name = _referenceArt.contains(id)
        ? 'reference_$id.webp'
        : _neonArt.contains(id)
        ? 'neon_$id.webp'
        : id == 'cinematic_campus'
        ? '$id.webp'
        : '$id.png';
    final art = Image.asset(
      'assets/illustrations/$name',
      width: width ?? size,
      height: size,
      fit: fit,
      matchTextDirection: mirror,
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
    final home = action != null;
    final reduced = MediaQuery.disableAnimationsOf(context);
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
        final artHeight =
            (home
                ? 151.0
                : art == 'projects_hero'
                ? 113.0
                : art == 'technologies_hero'
                ? 121.0
                : 131.0) +
            (scale - 1).clamp(0.0, 2.5) * 68;
        return ClipRect(
          child: Stack(
            children: [
              SizedBox(width: width, height: artHeight),
              Positioned.fill(
                top: reduced ? 0 : -parallax,
                child: PortalArt(
                  'cinematic_campus',
                  width: width,
                  size: artHeight,
                  fit: BoxFit.cover,
                  mirror: true,
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: AlignmentDirectional.centerStart,
                      end: AlignmentDirectional.centerEnd,
                      colors: const [
                        Color(0xee042e2b),
                        Color(0x42012c27),
                        Colors.transparent,
                      ],
                      stops: const [0, .48, .78],
                    ),
                  ),
                ),
              ),
              if (art == 'campus')
                PositionedDirectional(
                  end: -3,
                  bottom: reduced ? 0 : -parallax,
                  child: PortalArt(
                    'campus',
                    size: artHeight + 8,
                    width: width * .68,
                    fit: BoxFit.fill,
                    mirror: true,
                  ),
                )
              else
                PositionedDirectional(
                  end: width * .15,
                  top: artHeight * .28,
                  width: width * .16,
                  child: const _CampusSign(),
                ),
              if (art != 'campus')
                PositionedDirectional(
                  end: width * .04,
                  bottom: -4,
                  child: PortalArt(
                    art,
                    size: home ? 104 : 118,
                    width: home ? 120 : 185,
                    floating: true,
                  ),
                ),
              Positioned.fill(
                child: IgnorePointer(child: CustomPaint(painter: _HeroSweep())),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(
                  home ? 22 : 18,
                  home ? 23 : 12,
                  10,
                  13,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (!home) ...[
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xff25806b), Color(0xff06322c)],
                          ),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: mint.withValues(alpha: .65),
                          ),
                          boxShadow: const [
                            BoxShadow(color: Color(0x9056e0ab), blurRadius: 8),
                          ],
                        ),
                        child: SizedBox(
                          width: 44,
                          height: 44,
                          child: Icon(icon, color: warm, size: 25),
                        ),
                      ),
                      const SizedBox(width: 9),
                    ],
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: width * (home ? .62 : .47),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: Text.rich(
                                  _title(title),
                                  style: typography.headlineLarge?.copyWith(
                                    fontSize: home ? 23 : 25,
                                    height: 1,
                                  ),
                                  semanticsLabel: title,
                                ),
                              ),
                              if (home && art == 'campus') ...[
                                const SizedBox(width: 5),
                                const Icon(
                                  Icons.waving_hand_rounded,
                                  color: warm,
                                  size: 19,
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 4),
                          SizedBox(
                            width: home ? 171 : 157,
                            child: Text(
                              subtitle,
                              style: typography.bodySmall?.copyWith(
                                color: light,
                                fontSize: home ? 12 : 10,
                                height: 1.18,
                              ),
                            ),
                          ),
                          if (action != null) ...[
                            const SizedBox(height: 7),
                            action!,
                          ],
                          ?footer,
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

  TextSpan _title(String title) {
    final split = title.lastIndexOf(' ');
    if (split <= 0) {
      return TextSpan(
        text: title,
        style: const TextStyle(color: warm),
      );
    }
    return TextSpan(
      children: [
        TextSpan(
          text: title.substring(0, split + 1),
          style: const TextStyle(color: light),
        ),
        TextSpan(
          text: title.substring(split + 1),
          style: const TextStyle(color: warm),
        ),
      ],
    );
  }
}

class _CampusSign extends StatelessWidget {
  const _CampusSign();

  @override
  Widget build(BuildContext context) => const IgnorePointer(
    child: ExcludeSemantics(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          UniversityMark(size: 18, label: ''),
          Text(
            'جامعة الأقصى',
            textDirection: TextDirection.rtl,
            style: TextStyle(
              fontFamily: 'Cairo',
              fontSize: 6.5,
              color: Color(0xff2b2214),
              fontWeight: FontWeight.w800,
              height: 1.0,
            ),
          ),
          Text(
            'Al-Aqsa University',
            textDirection: TextDirection.ltr,
            style: TextStyle(
              fontFamily: 'Plus Jakarta Sans',
              fontSize: 4.5,
              color: Color(0xff2b2214),
              fontWeight: FontWeight.w800,
              height: 1.0,
            ),
          ),
        ],
      ),
    ),
  );
}

class _HeroSweep extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height - 13;
    final path = Path()
      ..moveTo(0, y - 15)
      ..cubicTo(
        size.width * .23,
        y - 6,
        size.width * .46,
        y + 26,
        size.width * .69,
        y + 4,
      )
      ..quadraticBezierTo(size.width * .88, y - 14, size.width, y - 5);
    final fill = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      fill,
      Paint()
        ..shader = const LinearGradient(
          colors: [Color(0xff0d5144), Color(0xff05352c), Color(0xff10694b)],
        ).createShader(Offset.zero & size),
    );
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6)
        ..color = gold.withValues(alpha: .57),
    );
    canvas.drawPath(
      path,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8
        ..shader = const LinearGradient(
          colors: [mint, gold, warm, Color(0xffe5b64f)],
        ).createShader(Offset.zero & size),
    );
  }

  @override
  bool shouldRepaint(covariant _HeroSweep oldDelegate) => false;
}
