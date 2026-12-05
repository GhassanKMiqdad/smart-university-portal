import 'package:flutter/material.dart';

import 'data/local_profile.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/projects_screen.dart';
import 'screens/services_screen.dart';
import 'screens/technologies_screen.dart';
import 'theme/portal_theme.dart';
import 'widgets/animated_background.dart';
import 'widgets/floating_nav_bar.dart';
import 'widgets/university_mark.dart';

void main() => runApp(const PortalApp());

class PortalApp extends StatelessWidget {
  const PortalApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: portalName,
    theme: portalTheme(),
    home: const _PortalShell(),
  );
}

class _PortalShell extends StatefulWidget {
  const _PortalShell();

  @override
  State<_PortalShell> createState() => _PortalShellState();
}

class _PortalShellState extends State<_PortalShell> {
  static const _screens = [
    HomeScreen(),
    ServicesScreen(),
    TechnologiesScreen(),
    ProjectsScreen(),
    ProfileScreen(),
  ];

  // Keep scroll positions in memory while the user visits the five sections.
  final _pageStorage = PageStorageBucket();
  PortalTab _current = PortalTab.home;
  bool _favorite = false;

  void _select(PortalTab next) {
    if (_current != next) setState(() => _current = next);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const AnimatedBackground(),
          SafeArea(
            bottom: false,
            minimum: const EdgeInsets.only(top: 10),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 870),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Column(
                      children: [
                        _UniversityHeader(
                          favorite: _favorite,
                          onFavorite: _current == PortalTab.home
                              ? () => setState(() => _favorite = !_favorite)
                              : null,
                        ),
                        Expanded(
                          child: PageStorage(
                            bucket: _pageStorage,
                            child: _screens[_current.index],
                          ),
                        ),
                      ],
                    ),
                    Positioned(
                      left: pageGutter,
                      right: pageGutter,
                      bottom:
                          FloatingNavBar.bottomGap +
                          MediaQuery.paddingOf(context).bottom,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 600),
                          child: FloatingNavBar(
                            current: _current,
                            onSelected: _select,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UniversityHeader extends StatelessWidget {
  const _UniversityHeader({required this.favorite, required this.onFavorite});

  final bool favorite;
  final VoidCallback? onFavorite;

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        pageGutter,
        4,
        pageGutter,
        12,
      ),
      child: Row(
        children: [
          UniversityMark(size: 42, label: university),
          Container(width: 1, height: 28, color: panelBorder),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  university,
                  style: text.titleMedium?.copyWith(fontSize: 15),
                ),
                Wrap(
                  spacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      portalName,
                      style: text.bodySmall?.copyWith(
                        color: mint,
                        fontSize: 9,
                        height: 1.15,
                      ),
                    ),
                    Text(
                      universityArabic,
                      textDirection: TextDirection.rtl,
                      style: text.bodySmall?.copyWith(
                        color: mint,
                        fontFamily: 'Cairo',
                        fontSize: 9,
                        height: 1.15,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (onFavorite != null)
            IconButton(
              key: const ValueKey('favorite'),
              tooltip: favorite ? 'Remove favorite' : 'Add favorite',
              isSelected: favorite,
              onPressed: onFavorite,
              constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
              padding: EdgeInsets.zero,
              icon: _HeaderGlass(
                child: AnimatedSwitcher(
                  duration: reduced
                      ? Duration.zero
                      : const Duration(milliseconds: 450),
                  transitionBuilder: (child, animation) => ScaleTransition(
                    scale: CurvedAnimation(
                      parent: animation,
                      curve: Curves.easeOutBack,
                    ),
                    child: child,
                  ),
                  child: favorite
                      ? const Icon(
                          Icons.favorite,
                          size: 18,
                          key: ValueKey(true),
                          color: warm,
                        )
                      : const Icon(
                          Icons.favorite_border,
                          size: 18,
                          key: ValueKey(false),
                          color: light,
                        ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _HeaderGlass extends StatelessWidget {
  const _HeaderGlass({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: 35,
    height: 35,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(13),
      border: Border.all(color: panelBorder),
      color: panel,
    ),
    child: child,
  );
}
