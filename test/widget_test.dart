import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_university_portal/data/catalog.dart';
import 'package:smart_university_portal/main.dart';
import 'package:smart_university_portal/screens/services_screen.dart';
import 'package:smart_university_portal/widgets/info_card.dart';

Finder tab(String name) => find.byKey(ValueKey('tab-$name'));

Future<SharedPreferences> mount(
  WidgetTester tester, {
  Map<String, Object> initial = const {'locale': 'en'},
  bool splash = false,
  bool reduced = false,
  Size size = const Size(390, 844),
  double scale = 1,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      FakeAccessibilityFeatures(disableAnimations: reduced);
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  SharedPreferences.setMockInitialValues(initial);
  final preferences = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    PortalApp(preferences: preferences, showSplash: splash),
  );
  await tester.pump(const Duration(milliseconds: 700));
  return preferences;
}

Future<void> select(WidgetTester tester, String name) async {
  await tester.tap(tab(name));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 700));
}

void main() {
  test('Catalog fixtures include all required content', () {
    expect(services.map((item) => item.title.en), [
      'Registration',
      'Advising',
      'E-Learning',
      'Library',
      'Exams',
      'Scholarships',
      'Certificates',
      'Complaints',
    ]);
    expect(technologies.map((item) => item.title.en), [
      'Flutter',
      'Dart',
      'Java',
      'Python',
      'Database',
      'Web Development',
      'Networking',
      'AI',
      'Cybersecurity',
      'Cloud Computing',
    ]);
    expect(projects, hasLength(10));
    expect(projects.map((item) => item.id).toSet(), hasLength(10));
    expect(stats.map((stat) => stat.$2), [2500, 120, 8, 85, 15, 95]);
  });

  testWidgets('Bilingual splash opens Home after three seconds', (
    tester,
  ) async {
    await mount(tester, splash: true);
    expect(find.text('البوابة الجامعية الذكية'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    await tester.pump(const Duration(milliseconds: 2000));
    expect(tab('home'), findsNothing);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));
    expect(tab('home'), findsOneWidget);
    expect(find.byType(InfoCard), findsNWidgets(6));
  });

  testWidgets('Favorite toggles repeatedly and survives tab changes', (
    tester,
  ) async {
    await mount(tester);
    final heart = find.byKey(const ValueKey('favorite'));
    await tester.tap(heart);
    await tester.pump(const Duration(milliseconds: 500));
    expect(tester.widget<IconButton>(heart).isSelected, true);
    await select(tester, 'services');
    expect(tester.widget<IconButton>(heart).isSelected, true);
    await tester.tap(heart);
    await tester.pump(const Duration(milliseconds: 500));
    expect(tester.widget<IconButton>(heart).isSelected, false);
  });

  testWidgets(
    'Services accept bilingual queries, show local detail and preserve search',
    (tester) async {
      await mount(tester);
      await tester.tap(find.text('Explore Services'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 700));
      final search = find.byType(TextField);
      await tester.enterText(search, 'lIbRaRy');
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Library'), findsOneWidget);
      expect(find.text('Registration'), findsNothing);
      await tester.enterText(search, 'المكتبة');
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Library'), findsOneWidget);
      await tester.tap(find.byTooltip('Details'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(
        find.textContaining('No official service request'),
        findsOneWidget,
      );
      await tester.tap(find.text('Close'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await select(tester, 'home');
      await select(tester, 'services');
      expect(tester.widget<TextField>(search).controller?.text, 'المكتبة');
      await tester.enterText(search, 'zzzzz');
      await tester.pump();
      expect(find.text('No results found'), findsOneWidget);
      await tester.tap(find.text('Clear search'));
      await tester.pump();
      expect(find.text('No results found'), findsNothing);
    },
  );

  testWidgets('Technologies and projects scroll to their tenth items', (
    tester,
  ) async {
    await mount(tester, reduced: true);
    await select(tester, 'technologies');
    await tester.scrollUntilVisible(
      find.text('Python'),
      240,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Python'), findsOneWidget);
    await select(tester, 'projects');
    await tester.scrollUntilVisible(
      find.text(projects.last.description.en),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Smart University Portal'), findsNWidgets(2));
  });

  testWidgets('Project filters and details work and preserve selection', (
    tester,
  ) async {
    await mount(tester);
    await select(tester, 'projects');
    await tester.tap(find.widgetWithText(ChoiceChip, 'Mobile'));
    await tester.pump(const Duration(milliseconds: 650));
    expect(find.text('Sofra'), findsOneWidget);
    expect(find.text('AI Vision Assistant'), findsNothing);
    await tester.tap(find.text('Sofra'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 560));
    expect(find.text('Sample project concept'), findsOneWidget);
    Navigator.of(tester.element(find.text('Sample project concept'))).pop();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 460));
    await select(tester, 'home');
    await select(tester, 'projects');
    expect(
      tester
          .widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Mobile'))
          .selected,
      true,
    );
  });

  testWidgets(
    'Header search opens local details and saved projects keep state',
    (tester) async {
      await mount(tester, reduced: true);
      await tester.tap(find.byTooltip('Search portal'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Database');
      await tester.pump();
      await tester.tap(find.widgetWithText(ListTile, 'Database'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Design tables with keys'), findsOneWidget);
      Navigator.of(
        tester.element(find.textContaining('Design tables with keys')),
      ).pop();
      await tester.pumpAndSettle();
      await select(tester, 'projects');
      await tester.tap(find.byTooltip('Save project').first);
      await tester.pump();
      expect(find.byTooltip('Remove saved project'), findsOneWidget);
      await select(tester, 'home');
      await select(tester, 'projects');
      expect(find.byTooltip('Remove saved project'), findsOneWidget);
    },
  );

  testWidgets('Home shortcuts reuse project details and the Projects tab', (
    tester,
  ) async {
    await mount(tester, reduced: true);
    final navTop = tester.getTopLeft(tab('home')).dy;
    final preview = find.text(projects[5].title.en);
    await tester.ensureVisible(preview);
    await tester.tap(preview);
    await tester.pump();
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('Sample project concept'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pump();
    expect(find.byType(AlertDialog), findsNothing);
    await tester.ensureVisible(find.text('View All'));
    await tester.tap(find.text('View All'));
    await tester.pump();
    expect(find.text('All'), findsOneWidget);
    expect(tester.getTopLeft(tab('home')).dy, navTop);
    expect(find.byTooltip('Project previews 2'), findsNothing);
    expect(find.byTooltip('Technology spotlight'), findsNothing);
  });

  testWidgets('Profile contact buttons scroll above the floating navigation', (
    tester,
  ) async {
    tester.view.padding = const FakeViewPadding(bottom: 34);
    await mount(tester, size: const Size(390, 620), scale: 1.55, reduced: true);
    await select(tester, 'profile');
    final scroll = tester
        .state<ScrollableState>(find.byType(Scrollable).first)
        .position;
    scroll.jumpTo(scroll.maxScrollExtent);
    await tester.pump();
    expect(
      tester.getBottomLeft(find.text('University Website')).dy,
      lessThan(tester.getTopLeft(tab('profile')).dy),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Arabic changes direction and persists when remounting', (
    tester,
  ) async {
    final preferences = await mount(tester);
    await tester.tap(find.byKey(const ValueKey('language')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 330));
    await tester.tap(find.text('العربية'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 420));
    expect(find.text('أهلًا بعودتك'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.text('أهلًا بعودتك'))),
      TextDirection.rtl,
    );
    expect(preferences.getString('locale'), 'ar');
    await tester.pumpWidget(const SizedBox());
    await tester.pumpWidget(
      PortalApp(preferences: preferences, showSplash: false),
    );
    await tester.pump();
    expect(find.text('أهلًا بعودتك'), findsOneWidget);
  });

  testWidgets(
    'Profile editing saves locally and missing CV gets an honest state',
    (tester) async {
      final preferences = await mount(tester, reduced: true);
      await select(tester, 'profile');
      await tester.tap(find.text('Edit Profile'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));
      await tester.enterText(find.byType(TextField).first, 'Test Student');
      await tester.enterText(find.byType(TextField).last, 'Test biography');
      await tester.tap(find.text('Save'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 350));
      expect(find.text('Test Student'), findsOneWidget);
      expect(preferences.getString('profile-name'), 'Test Student');
      await tester.ensureVisible(find.text('Download CV'));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.tap(find.text('Download CV'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 320));
      expect(
        find.text('No CV has been added to this profile.'),
        findsOneWidget,
      );
    },
  );

  for (final width in [320.0, 360.0, 390.0, 430.0, 820.0]) {
    for (final language in ['en', 'ar']) {
      testWidgets(
        '$language viewport ${width.round()} with reduced motion and larger text',
        (tester) async {
          await mount(
            tester,
            initial: {'locale': language},
            reduced: true,
            scale: width <= 360 ? 1.55 : 1.25,
            size: Size(width, width > 430 ? 390 : 844),
          );
          expect(tester.takeException(), isNull);
          for (final name in [
            'services',
            'technologies',
            'projects',
            'profile',
            'home',
          ]) {
            await select(tester, name);
            expect(
              tester.takeException(),
              isNull,
              reason: '$language $width $name',
            );
            if (name == 'services') {
              expect(find.byType(ServicesScreen), findsOneWidget);
            }
          }
        },
      );
    }
  }
}
