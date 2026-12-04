import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/local_profile.dart';
import 'l10n/portal_strings.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/projects_screen.dart';
import 'screens/services_screen.dart';
import 'screens/technologies_screen.dart';
import 'theme/portal_theme.dart';
import 'widgets/animated_background.dart';
import 'widgets/floating_nav_bar.dart';
import 'widgets/university_mark.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final preferences = await SharedPreferences.getInstance();
  runApp(PortalApp(preferences: preferences));
}

class PortalApp extends StatelessWidget {
  const PortalApp({super.key, required this.preferences});

  final SharedPreferences preferences;

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    onGenerateTitle: portalName.of,
    supportedLocales: const [Locale('en'), Locale('ar')],
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    theme: portalTheme(false),
    builder: (context, child) =>
        Theme(data: portalTheme(isArabic(context)), child: child!),
    home: _PortalShell(preferences: preferences),
  );
}

class _PortalShell extends StatefulWidget {
  const _PortalShell({required this.preferences});

  final SharedPreferences preferences;

  @override
  State<_PortalShell> createState() => _PortalShellState();
}

class _PortalShellState extends State<_PortalShell> {
  final _pane = PageStorageBucket();
  PortalTab _current = PortalTab.home;
  final Set<PortalTab> _visited = {PortalTab.home};
  bool _favorite = false;

  void _select(PortalTab next) {
    if (_current == next) return;
    setState(() {
      _current = next;
      _visited.add(next);
    });
  }

  Widget _screen(PortalTab tab) => switch (tab) {
    PortalTab.home => const HomeScreen(),
    PortalTab.services => const ServicesScreen(),
    PortalTab.technologies => const TechnologiesScreen(),
    PortalTab.projects => const ProjectsScreen(),
    PortalTab.profile => ProfileScreen(preferences: widget.preferences),
  };

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.disableAnimationsOf(context);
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
                            bucket: _pane,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                for (final tab in PortalTab.values.where(
                                  _visited.contains,
                                ))
                                  Offstage(
                                    key: ValueKey(tab),
                                    offstage: _current != tab,
                                    child: TickerMode(
                                      enabled: _current == tab,
                                      child: ExcludeFocus(
                                        excluding: _current != tab,
                                        child: TweenAnimationBuilder<double>(
                                          tween: Tween(
                                            begin: 0,
                                            end: _current == tab ? 1 : 0,
                                          ),
                                          duration: reduced || _current != tab
                                              ? Duration.zero
                                              : const Duration(
                                                  milliseconds: 450,
                                                ),
                                          curve: Curves.easeOutCubic,
                                          child: _screen(tab),
                                          builder: (context, value, child) =>
                                              Opacity(
                                                opacity: value,
                                                child: Transform.translate(
                                                  offset: Offset(
                                                    0,
                                                    8 * (1 - value),
                                                  ),
                                                  child: child,
                                                ),
                                              ),
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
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
          UniversityMark(size: 42, label: university.of(context)),
          Container(width: 1, height: 28, color: panelBorder),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  university.of(context),
                  style: text.titleMedium?.copyWith(fontSize: 15),
                ),
                Text(
                  portalName.of(context),
                  style: text.bodySmall?.copyWith(
                    color: mint,
                    fontSize: 9,
                    height: 1.15,
                  ),
                ),
              ],
            ),
          ),
          if (onFavorite != null)
            IconButton(
              key: const ValueKey('favorite'),
              tooltip: favorite
                  ? context.tr('Remove favorite', 'إزالة من المفضلة')
                  : context.tr('Add favorite', 'إضافة إلى المفضلة'),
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
