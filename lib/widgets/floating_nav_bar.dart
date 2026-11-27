import 'dart:ui';

import 'package:material_ui/material_ui.dart';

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

  final PortalTab current;
  final ValueChanged<PortalTab> onSelected;

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    final motion = reduced ? Duration.zero : const Duration(milliseconds: 400);
    final radius = BorderRadius.circular(34);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: const [
          BoxShadow(
            color: Color(0x8c002518),
            blurRadius: 22,
            offset: Offset(0, 7),
          ),
          BoxShadow(color: Color(0x4d67dcb3), blurRadius: 13),
        ],
      ),
      child: ClipRRect(
        borderRadius: radius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            padding: const EdgeInsets.all(4),
            height:
                54 +
                (MediaQuery.textScalerOf(context).scale(10) - 10).clamp(
                  0.0,
                  30.0,
                ),
            decoration: BoxDecoration(
              borderRadius: radius,
              border: Border.all(color: const Color(0xffe5fdf1), width: 1.2),
              gradient: const LinearGradient(
                colors: [
                  Color(0xf5ddf5e9),
                  Color(0xec95c8b9),
                  Color(0xf0e0efe1),
                ],
              ),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final width = constraints.maxWidth / PortalTab.values.length;
                return Stack(
                  children: [
                    AnimatedPositionedDirectional(
                      duration: motion,
                      curve: Curves.easeOutCubic,
                      start: current.index * width,
                      width: width,
                      top: 0,
                      bottom: 0,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(color: warm, width: 1.9),
                          gradient: const LinearGradient(
                            colors: [Color(0xff128b69), emerald, deep],
                          ),
                          boxShadow: const [
                            BoxShadow(color: Color(0x9cd4af37), blurRadius: 9),
                          ],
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
                                  borderRadius: BorderRadius.circular(26),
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
                                            color: tab == current ? warm : ink,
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
                                                fontSize: 10,
                                                fontWeight: FontWeight.w800,
                                                color: tab == current
                                                    ? light
                                                    : ink,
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
