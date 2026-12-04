import 'package:material_ui/material_ui.dart';
import 'package:flutter_my_profile_app/app_const.dart';
import 'package:flutter_my_profile_app/l10n/generated/app_localizations.dart';
import 'package:flutter_my_profile_app/main.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> switchTo(WidgetTester tester, String label) async {
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

Future<void> openSection(WidgetTester tester, String key) async {
  await tester.tap(find.byKey(ValueKey(key)));
  await tester.pumpAndSettle();
}

Future<void> goBack(WidgetTester tester) async {
  await tester.tap(find.byType(BackButton));
  await tester.pumpAndSettle();
}

void main() {
  late AppLocalizations ja;
  late AppLocalizations en;

  setUpAll(() async {
    ja = await AppLocalizations.delegate.load(const Locale('ja'));
    en = await AppLocalizations.delegate.load(const Locale('en'));
  });

  testWidgets('home switches both ways and supplies Japanese Material labels', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp(initialLocale: Locale('ja')));
    await tester.pumpAndSettle();
    expect(find.text(ja.developmentExperience), findsOneWidget);
    final japaneseContext = tester.element(find.byType(Scaffold));
    expect(Localizations.localeOf(japaneseContext), const Locale('ja'));
    expect(MaterialLocalizations.of(japaneseContext).backButtonTooltip, '戻る');

    await switchTo(tester, 'English');
    expect(find.text(en.developmentExperience), findsOneWidget);
    expect(find.text(ja.developmentExperience), findsNothing);
    await switchTo(tester, '日本語');
    expect(find.text(ja.developmentExperience), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an open development detail and its back stack change language', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp(initialLocale: Locale('ja')));
    await tester.pumpAndSettle();
    await openSection(tester, 'development');
    await tester.tap(find.byKey(const ValueKey('experience-1')));
    await tester.pumpAndSettle();
    expect(find.text(ja.projectOjtContent), findsOneWidget);

    await switchTo(tester, 'English');
    expect(find.text(en.projectOjtContent), findsOneWidget);
    expect(find.text(ja.projectOjtContent), findsNothing);
    expect(find.text(en.responsibilities), findsOneWidget);
    expect(find.text(en.projectOjtRole), findsOneWidget);

    await goBack(tester);
    expect(find.text(en.projectOjtTitle), findsOneWidget);
    await goBack(tester);
    expect(find.text(en.developmentExperience), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('teaching content and qualifications are fully localized', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp(initialLocale: Locale('en')));
    await tester.pumpAndSettle();
    await openSection(tester, 'teaching');
    await tester.tap(find.byKey(const ValueKey('experience-0')));
    await tester.pumpAndSettle();
    expect(find.text(en.teaching2026Content), findsOneWidget);
    await switchTo(tester, '日本語');
    expect(find.text(ja.teaching2026Content), findsOneWidget);

    await goBack(tester);
    await goBack(tester);
    await openSection(tester, 'certifications');
    expect(find.text(ja.phpCertification), findsOneWidget);
    await switchTo(tester, 'English');
    expect(find.text(en.phpCertification), findsOneWidget);
    expect(find.text(en.pythonCertification), findsOneWidget);
    expect(find.text(en.dressmakingCertification), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('recent projects remain first and translate in the open list', (
    tester,
  ) async {
    await tester.pumpWidget(const MyApp(initialLocale: Locale('ja')));
    await tester.pumpAndSettle();
    await openSection(tester, 'portfolio');
    expect(find.text(ja.recentAndroidStudioTitle), findsOneWidget);
    await switchTo(tester, 'English');
    final tiles = tester.widgetList<ListTile>(find.byType(ListTile)).toList();
    expect((tiles.first.title! as Text).data, en.recentAndroidStudioTitle);
    expect(find.text(en.recentAndroidStudioDescription), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test(
    'both languages preserve the same dates, project links, and ordering',
    () {
      final japaneseProjects = [
        ...portphorioRecentList(ja),
        ...portphorioAndroidList(ja),
        ...portphorioFlutterList(ja),
        ...portphorioiOSList(ja),
        ...portphorioXamarinList(ja),
        ...portphorioKMPList(ja),
        ...portphorioMonacaList(ja),
      ];
      final englishProjects = [
        ...portphorioRecentList(en),
        ...portphorioAndroidList(en),
        ...portphorioFlutterList(en),
        ...portphorioiOSList(en),
        ...portphorioXamarinList(en),
        ...portphorioKMPList(en),
        ...portphorioMonacaList(en),
      ];
      expect(japaneseProjects, hasLength(22));
      expect(
        englishProjects.map((p) => p.url),
        japaneseProjects.map((p) => p.url),
      );
      expect(englishProjects.take(6).map((p) => p.url), [
        'https://github.com/LeoAndo/android-studio-empty-views-activity-templates',
        'https://leoando.github.io/jec-25cm-hybrid-app/',
        'https://leoando.github.io/jec-25cm-kotlin/',
        'https://leoando.github.io/jec-26cm-android-programming-1/',
        'https://github.com/LeoAndo/JecJava26cmScannerDemo',
        'https://github.com/LeoAndo/arb-excel-converter',
      ]);
      expect(devList(en).map((p) => p.kikan), devList(ja).map((p) => p.kikan));
      expect(
        schoolWorkList(en).map((p) => p.kikan),
        schoolWorkList(ja).map((p) => p.kikan),
      );
    },
  );

  testWidgets('language controls and English content fit a narrow phone', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const MyApp(initialLocale: Locale('en')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await openSection(tester, 'development');
    expect(tester.takeException(), isNull);
    await tester.tap(find.byKey(const ValueKey('experience-0')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await switchTo(tester, '日本語');
    expect(find.text(ja.responsibilities), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
