import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_university_portal/data/catalog.dart';
import 'package:smart_university_portal/main.dart';
import 'package:smart_university_portal/widgets/custom_button.dart';
import 'package:smart_university_portal/widgets/info_card.dart';

Finder tab(String name) => find.byKey(ValueKey('tab-$name'));

Future<void> mount(
  WidgetTester tester, {
  Size size = const Size(390, 844),
  double scale = 1,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  tester.platformDispatcher.accessibilityFeaturesTestValue =
      const FakeAccessibilityFeatures(disableAnimations: true);
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(const PortalApp());
}

Future<void> select(WidgetTester tester, String name) async {
  await tester.tap(tab(name));
  await tester.pumpAndSettle();
}

void main() {
  test('Catalog data contains exactly the assigned entries', () {
    expect(stats.map((stat) => stat.$1), [
      'Students',
      'Courses',
      'Departments',
      'Instructors',
      'Laboratories',
      'Graduation Rate',
    ]);
    expect(services.map((item) => item.title), [
      'Registration',
      'Advising',
      'E-Learning',
      'Library',
      'Exams',
      'Scholarships',
      'Certificates',
      'Complaints',
    ]);
    expect(technologies.map((item) => item.title), [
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
  });

  testWidgets('Starts on Home with six statistics and a two-state heart', (
    tester,
  ) async {
    await mount(tester);
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.byType(InfoCard), findsNWidgets(6));
    expect(find.text('Illustrative figures'), findsOneWidget);
    final heart = find.byKey(const ValueKey('favorite'));
    expect(tester.widget<IconButton>(heart).isSelected, false);
    await tester.tap(heart);
    await tester.pumpAndSettle();
    expect(tester.widget<IconButton>(heart).isSelected, true);
    await select(tester, 'services');
    expect(heart, findsNothing);
    await select(tester, 'home');
    expect(tester.widget<IconButton>(heart).isSelected, true);
    await tester.tap(heart);
    await tester.pumpAndSettle();
    expect(tester.widget<IconButton>(heart).isSelected, false);
  });

  testWidgets('Service buttons open local guidance for all eight services', (
    tester,
  ) async {
    await mount(tester);
    await select(tester, 'services');
    expect(find.byType(GridView), findsOneWidget);
    for (final service in services) {
      final button = find.byTooltip('View ${service.title}');
      await tester.scrollUntilVisible(
        button,
        140,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(find.text(service.detail!), findsOneWidget);
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);
    }
  });

  testWidgets('Technology grid and project list scroll to their tenth item', (
    tester,
  ) async {
    await mount(tester);
    await select(tester, 'technologies');
    expect(find.byType(GridView), findsOneWidget);
    final lastTechnology = find.text(technologies.last.title);
    await tester.scrollUntilVisible(
      lastTechnology,
      240,
      scrollable: find.byType(Scrollable).last,
    );
    expect(lastTechnology, findsOneWidget);
    await select(tester, 'projects');
    expect(find.byType(ListView), findsOneWidget);
    expect(find.text('Sample student projects'), findsOneWidget);
    final lastProject = find.text(projects.last.description);
    await tester.scrollUntilVisible(lastProject, 200);
    expect(lastProject, findsOneWidget);
  });

  testWidgets('English stays left-to-right on an Arabic device', (
    tester,
  ) async {
    tester.platformDispatcher.localesTestValue = const [Locale('ar')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    await mount(tester);
    final welcome = find.text('Welcome Back');
    expect(welcome, findsOneWidget);
    expect(Directionality.of(tester.element(welcome)), TextDirection.ltr);
    expect(find.text('جامعة الأقصى'), findsOneWidget);
  });

  testWidgets('Profile includes the four contact actions and their result', (
    tester,
  ) async {
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    String? launched;
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'launch');
      launched = (call.arguments as Map)['url'] as String;
      return true;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    await mount(tester);
    await select(tester, 'profile');
    expect(find.text('Student Name'), findsOneWidget);
    expect(find.text('Certificates'), findsOneWidget);
    expect(find.byType(Chip), findsNWidgets(4));

    final missing = {
      'Email': 'No personal email is configured.',
      'Phone': 'No personal phone number is configured.',
      'Download CV': 'No CV has been added to this profile.',
    };
    for (final entry in missing.entries) {
      final button = find.widgetWithText(CustomButton, entry.key);
      await tester.ensureVisible(button);
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(find.text(entry.value), findsOneWidget);
    }
    expect(launched, isNull);

    final website = find.widgetWithText(CustomButton, 'University Website');
    await tester.ensureVisible(website);
    await tester.tap(website);
    await tester.pumpAndSettle();
    expect(launched, 'https://www.alaqsa.edu.ps');
  });

  testWidgets('Contact buttons scroll above navigation at larger text sizes', (
    tester,
  ) async {
    tester.view.padding = const FakeViewPadding(bottom: 34);
    await mount(tester, size: const Size(390, 620), scale: 1.55);
    await select(tester, 'profile');
    final scroll = tester
        .state<ScrollableState>(find.byType(Scrollable))
        .position;
    scroll.jumpTo(scroll.maxScrollExtent);
    await tester.pumpAndSettle();
    expect(
      tester.getBottomLeft(find.text('Download CV')).dy,
      lessThan(tester.getTopLeft(tab('profile')).dy),
    );
    expect(tester.takeException(), isNull);
  });

  for (final width in [320.0, 360.0, 390.0, 430.0, 820.0]) {
    testWidgets('Five tabs fit at width ${width.round()}', (tester) async {
      await mount(
        tester,
        size: Size(width, width > 430 ? 390 : 844),
        scale: width <= 360 ? 1.55 : 1.25,
      );
      for (final name in [
        'services',
        'technologies',
        'projects',
        'profile',
        'home',
      ]) {
        await select(tester, name);
        expect(tester.takeException(), isNull, reason: '$width $name');
      }
    });
  }
}
