import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_university_portal/data/catalog.dart';
import 'package:smart_university_portal/main.dart';
import 'package:smart_university_portal/screens/services_screen.dart';
import 'package:smart_university_portal/widgets/info_card.dart';
import 'package:smart_university_portal/widgets/custom_button.dart';

Finder tab(String name) => find.byKey(ValueKey('tab-$name'));

Future<SharedPreferences> mount(
  WidgetTester tester, {
  Map<String, Object> initial = const {},
  String language = 'en',
  bool reduced = false,
  Size size = const Size(390, 844),
  double scale = 1,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.localesTestValue = [Locale(language)];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  tester.view.physicalSize = size;
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      FakeAccessibilityFeatures(disableAnimations: reduced);
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  SharedPreferences.setMockInitialValues(initial);
  final preferences = await SharedPreferences.getInstance();
  await tester.pumpWidget(PortalApp(preferences: preferences));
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

  testWidgets('Home opens directly with six cards and the required heart', (
    tester,
  ) async {
    await mount(tester);
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.byType(InfoCard), findsNWidgets(6));
    expect(find.byKey(const ValueKey('favorite')), findsOneWidget);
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
    expect(heart, findsNothing);
    await select(tester, 'home');
    expect(tester.widget<IconButton>(heart).isSelected, true);
    await tester.tap(heart);
    await tester.pump(const Duration(milliseconds: 500));
    expect(tester.widget<IconButton>(heart).isSelected, false);
  });

  testWidgets('Service cards expose their required actions', (tester) async {
    await mount(tester);
    await select(tester, 'services');
    expect(find.byType(GridView), findsOneWidget);
    expect(find.text('Registration'), findsOneWidget);
    await tester.tap(find.byTooltip('View Registration'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Review your study plan'), findsOneWidget);
    await tester.tap(find.text('Close'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
  });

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

  testWidgets('Arabic device locale uses right-to-left layout', (tester) async {
    await mount(tester, language: 'ar', reduced: true);
    final welcome = find.text('أهلًا بعودتك');
    expect(welcome, findsOneWidget);
    expect(Directionality.of(tester.element(welcome)), TextDirection.rtl);
  });

  testWidgets(
    'Profile displays the student and four required contact buttons',
    (tester) async {
      await mount(
        tester,
        reduced: true,
        initial: {
          'profile-name': 'Test Student',
          'profile-bio': 'Test biography',
        },
      );
      await select(tester, 'profile');
      expect(find.text('Test Student'), findsOneWidget);
      expect(find.text('Test biography'), findsOneWidget);
      for (final label in [
        'Email',
        'Phone',
        'University Website',
        'Download CV',
      ]) {
        expect(find.widgetWithText(CustomButton, label), findsOneWidget);
      }
      final download = find.text('Download CV');
      await tester.ensureVisible(download);
      await tester.tap(download);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 340));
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
            language: language,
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
