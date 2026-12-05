import 'package:flutter/material.dart';

import '../theme/portal_theme.dart';

const _referenceArt = {
  'home_students',
  'home_courses',
  'home_departments',
  'home_labs',
  'home_instructors',
  'home_graduation',
  'ai_learning',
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
  'library',
  'library_project',
  'nesthire',
  'portal',
  'python',
  'registration',
  'sofra',
  'vision',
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
  const PortalArt(this.id, {super.key, this.size = 88, this.width});

  final String id;
  final double size;
  final double? width;

  @override
  Widget build(BuildContext context) {
    final name = _referenceArt.contains(id)
        ? 'reference_$id.webp'
        : _neonArt.contains(id)
        ? 'neon_$id.webp'
        : '$id.png';
    return Image.asset(
      'assets/illustrations/$name',
      width: width ?? size,
      height: size,
      fit: BoxFit.contain,
      excludeFromSemantics: true,
    );
  }
}

enum CampusScene { home, services, technologies, projects, profile }

class CampusSceneArt extends StatelessWidget {
  const CampusSceneArt(this.scene, {super.key});

  final CampusScene scene;

  @override
  Widget build(BuildContext context) => Image.asset(
    'assets/illustrations/scene_${scene.name}.webp',
    fit: BoxFit.cover,
    filterQuality: FilterQuality.medium,
    excludeFromSemantics: true,
  );
}

class CampusHero extends StatelessWidget {
  const CampusHero({
    super.key,
    required this.title,
    this.subtitle,
    required this.icon,
    required this.scene,
  });

  final String title;
  final String? subtitle;
  final IconData icon;
  final CampusScene scene;

  @override
  Widget build(BuildContext context) {
    final home = scene == CampusScene.home;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: pageGutter),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 620;
          final largerText = MediaQuery.textScalerOf(context).scale(14) > 19;
          final width = constraints.maxWidth * (largerText ? .84 : .69);
          final radius = BorderRadius.circular(25);
          return DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              borderRadius: radius,
              border: Border.all(color: panelBorder),
            ),
            child: ClipRRect(
              borderRadius: radius,
              child: Stack(
                children: [
                  PositionedDirectional(
                    start: home ? 0 : constraints.maxWidth * .30,
                    end: 0,
                    top: 0,
                    bottom: 0,
                    child: CampusSceneArt(scene),
                  ),
                  const Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: AlignmentDirectional.centerStart,
                          end: AlignmentDirectional.centerEnd,
                          colors: [
                            Color(0xff0b241e),
                            Color(0xe908221c),
                            Color(0x86081c18),
                            Color(0x12081c18),
                          ],
                          stops: [0, .32, .65, 1],
                        ),
                      ),
                    ),
                  ),
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: home ? (wide ? 222 : 183) : (wide ? 172 : 142),
                    ),
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      heightFactor: 1,
                      child: SizedBox(
                        width: width,
                        child: Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            18,
                            17,
                            0,
                            17,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (!home) ...[
                                Icon(icon, color: warm, size: 21),
                                const SizedBox(height: 6),
                              ],
                              Text(
                                title,
                                style: Theme.of(context).textTheme.headlineLarge
                                    ?.copyWith(
                                      color: light,
                                      fontSize: wide ? 37 : (home ? 28 : 25),
                                      height: 1.08,
                                    ),
                              ),
                              if (subtitle case final subtitle?) ...[
                                const SizedBox(height: 7),
                                Text(
                                  subtitle,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    height: 1.28,
                                    color: Color(0xffdae8df),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
