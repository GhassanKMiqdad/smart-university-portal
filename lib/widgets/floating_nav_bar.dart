import 'dart:ui';

import 'package:flutter/material.dart';

import '../l10n/portal_strings.dart';
import '../theme/portal_theme.dart';

enum PortalTab {
  home(Icons.home_outlined, TextPair('Home', 'الرئيسية')),
  services(Icons.grid_view_rounded, TextPair('Services', 'الخدمات')),
  technologies(Icons.code_rounded, TextPair('Technologies', 'التقنيات')),
  projects(Icons.layers_outlined, TextPair('Projects', 'المشاريع')),
  profile(Icons.person_outline_rounded, TextPair('Profile', 'الملف الشخصي'));

  const PortalTab(this.icon, this.label);

  final IconData icon;
  final TextPair label;
}

class FloatingNavBar extends StatelessWidget {
  const FloatingNavBar({
    super.key,
    required this.current,
    required this.onSelected,
  });

  static const bottomGap = 16.0;

  static double scrollClearanceOf(BuildContext context) {
    if (MediaQuery.viewInsetsOf(context).bottom > 0) return 16;
    return heightOf(context) +
        bottomGap +
        MediaQuery.paddingOf(context).bottom +
        12;
  }

  static double heightOf(BuildContext context) =>
      62 + (MediaQuery.textScalerOf(context).scale(11) - 11).clamp(0.0, 30.0);

  final PortalTab current;
  final ValueChanged<PortalTab> onSelected;

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    final motion = reduced ? Duration.zero : const Duration(milliseconds: 400);
    final radius = BorderRadius.circular(23);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: const [
          BoxShadow(
            color: Color(0xaa000000),
            blurRadius: 22,
            offset: Offset(0, 7),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            padding: const EdgeInsets.all(5),
            height: heightOf(context),
            decoration: BoxDecoration(
              borderRadius: radius,
              border: Border.all(color: const Color(0xff496b5f)),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xf21a382f), Color(0xf10a221c)],
              ),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth / PortalTab.values.length;
                final activeWidth = width - 4;
                final offset = current.index * width + 2;
                return Stack(
                  children: [
                    AnimatedPositionedDirectional(
                      duration: motion,
                      curve: Curves.easeOutCubic,
                      start: offset,
                      width: activeWidth,
                      top: 0,
                      bottom: 0,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: const Color(0xff305447),
                          border: Border.all(color: const Color(0xff709280)),
                        ),
                      ),
                    ),
                    Material(
                      color: Colors.transparent,
                      child: Row(
                        children: [
                          for (final tab in PortalTab.values)
                            Expanded(
                              child: Semantics(
                                selected: tab == current,
                                button: true,
                                label: tab.label.of(context),
                                child: InkWell(
                                  key: ValueKey('tab-${tab.name}'),
                                  onTap: () => onSelected(tab),
                                  borderRadius: BorderRadius.circular(17),
                                  child: ExcludeSemantics(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        AnimatedScale(
                                          scale: tab == current ? 1.10 : 1,
                                          duration: motion,
                                          curve: Curves.easeOutBack,
                                          child: Icon(
                                            tab.icon,
                                            size: 21,
                                            color: tab == current
                                                ? warm
                                                : muted,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 3,
                                          ),
                                          child: FittedBox(
                                            fit: BoxFit.scaleDown,
                                            child: Text(
                                              tab.label.of(context),
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: tab == current
                                                    ? FontWeight.w800
                                                    : FontWeight.w600,
                                                color: tab == current
                                                    ? light
                                                    : muted,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
