import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'data/local_profile.dart';
import 'l10n/portal_strings.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/projects_screen.dart';
import 'screens/services_screen.dart';
import 'screens/splash_screen.dart';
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

class PortalApp extends StatefulWidget {
  const PortalApp({
    super.key,
    required this.preferences,
    this.showSplash = true,
  });

  final SharedPreferences preferences;
  final bool showSplash;

  @override
  State<PortalApp> createState() => _PortalAppState();
}

class _PortalAppState extends State<PortalApp> {
  static const _locales = [Locale('en'), Locale('ar')];
  late Locale? _locale = switch (widget.preferences.getString('locale')) {
    'ar' => const Locale('ar'),
    'en' => const Locale('en'),
    _ => null,
  };
  late bool _splash = widget.showSplash;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (_splash) {
      _timer = Timer(
        const Duration(seconds: 3),
        () => setState(() => _splash = false),
      );
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _setLanguage(String code) {
    if (_locale?.languageCode == code) return;
    setState(() => _locale = Locale(code));
    unawaited(widget.preferences.setString('locale', code));
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    onGenerateTitle: portalName.of,
    locale: _locale,
    supportedLocales: _locales,
    localizationsDelegates: GlobalMaterialLocalizations.delegates,
    theme: portalTheme(false),
    builder: (context, child) =>
        Theme(data: portalTheme(isArabic(context)), child: child!),
    home: Builder(
      builder: (context) {
        final reduced = MediaQuery.disableAnimationsOf(context);
        return AnimatedSwitcher(
          duration: reduced ? Duration.zero : const Duration(milliseconds: 450),
          child: _splash
              ? const SplashScreen()
              : _PortalShell(
                  preferences: widget.preferences,
                  onLanguage: _setLanguage,
                ),
        );
      },
    ),
  );
}

class _PortalShell extends StatefulWidget {
  const _PortalShell({required this.preferences, required this.onLanguage});

  final SharedPreferences preferences;
  final ValueChanged<String> onLanguage;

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
    FocusManager.instance.primaryFocus?.unfocus();
    if (!MediaQuery.disableAnimationsOf(context)) {
      unawaited(HapticFeedback.selectionClick());
    }
    setState(() {
      _current = next;
      _visited.add(next);
    });
  }

  Widget _screen(PortalTab tab) => switch (tab) {
    PortalTab.home => HomeScreen(
      onServices: () => _select(PortalTab.services),
      onProjects: () => _select(PortalTab.projects),
    ),
    PortalTab.services => const ServicesScreen(),
    PortalTab.technologies => const TechnologiesScreen(),
    PortalTab.projects => const ProjectsScreen(),
    PortalTab.profile => ProfileScreen(preferences: widget.preferences),
  };

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    final keyboard = MediaQuery.viewInsetsOf(context).bottom > 0;
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const AnimatedBackground(),
          SafeArea(
            bottom: false,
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
                          onFavorite: () =>
                              setState(() => _favorite = !_favorite),
                          onLanguage: widget.onLanguage,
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
                    if (!keyboard)
                      Positioned(
                        left: 13,
                        right: 13,
                        bottom: 9 + MediaQuery.paddingOf(context).bottom,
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
  const _UniversityHeader({
    required this.favorite,
    required this.onFavorite,
    required this.onLanguage,
  });

  final bool favorite;
  final VoidCallback onFavorite;
  final ValueChanged<String> onLanguage;

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 8, 10, 7),
      child: Row(
        children: [
          UniversityMark(size: 47, label: university.of(context)),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  university.of(context),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  portalName.of(context),
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(color: mint),
                ),
              ],
            ),
          ),
          IconButton(
            key: const ValueKey('favorite'),
            tooltip: favorite
                ? context.tr('Remove favorite', 'إزالة من المفضلة')
                : context.tr('Add favorite', 'إضافة إلى المفضلة'),
            isSelected: favorite,
            onPressed: onFavorite,
            icon: AnimatedSwitcher(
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
                  ? const Icon(Icons.favorite, key: ValueKey(true), color: warm)
                  : const Icon(
                      Icons.favorite_border,
                      key: ValueKey(false),
                      color: mint,
                    ),
            ),
          ),
          Semantics(
            button: true,
            label: context.tr('Language', 'اللغة'),
            child: PopupMenuButton<String>(
              key: const ValueKey('language'),
              tooltip: context.tr('Language', 'اللغة'),
              onSelected: onLanguage,
              itemBuilder: (_) => const [
                PopupMenuItem(
                  value: 'en',
                  child: Text(
                    'English',
                    style: TextStyle(fontFamily: 'Plus Jakarta Sans'),
                  ),
                ),
                PopupMenuItem(
                  value: 'ar',
                  child: Text('العربية', style: TextStyle(fontFamily: 'Cairo')),
                ),
              ],
              child: Container(
                constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 7),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.language_rounded, color: mint, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      context.tr('EN', 'ع'),
                      style: const TextStyle(
                        color: light,
                        fontWeight: FontWeight.w800,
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
