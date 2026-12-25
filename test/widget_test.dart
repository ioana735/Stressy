import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stressy/data/notification_service.dart';
import 'package:stressy/data/storage_service.dart';
import 'package:stressy/l10n/app_localizations.dart';
import 'package:stressy/main.dart';
import 'package:stressy/state/tracker_provider.dart';
import 'package:table_calendar/table_calendar.dart';

/// Regresii vazute pe un ecran Android ingust (360x800).
void main() {
  const longName = 'Limbaje formale si tehnici de compilare';

  // fontul real, nu cel de test (mult mai lat), ca sa masuram ce vede userul
  setUpAll(() async {
    final loader = FontLoader('PlusJakartaSans');
    for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold', 'ExtraBold']) {
      loader.addFont(rootBundle.load('assets/fonts/PlusJakartaSans-$w.ttf'));
    }
    await loader.load();
  });

  Future<void> pumpApp(WidgetTester tester, {double textScale = 1, String lang = 'ro', String setting = 'system'}) async {
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    tester.view.physicalSize = const Size(360 * 3, 800 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);
    tester.platformDispatcher.localesTestValue = [Locale(lang)];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    SharedPreferences.setMockInitialValues({
      'settings': jsonEncode({'universityGrades': true, 'language': setting}),
      'grades': jsonEncode([
        {'id': 'g', 'subject': longName, 'credits': 5, 'directGrade': 8.8},
      ]),
    });
    final storage = await StorageService.create();
    await tester.pumpWidget(ProviderScope(
      overrides: [
        storageProvider.overrideWithValue(storage),
        notificationProvider.overrideWithValue(NotificationService()),
      ],
      child: const StressyApp(),
    ));
    await tester.pump(const Duration(milliseconds: 300));
  }

  testWidgets('Numele lung al materiei nu intra peste nota', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('NOTE'));
    await tester.pump(const Duration(milliseconds: 300));
    final name = tester.getRect(find.text(longName));
    final grade = tester.getRect(find.text('8.80').last);
    expect(name.right, lessThanOrEqualTo(grade.left));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Calendarul din Plan e in romana', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('PLAN'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(
        find.descendant(
            of: find.byWidgetPredicate((w) => w is TableCalendar),
            matching: find.text('mie.')),
        findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  for (final (lang, tabs) in [
    ('ro', ['PLAN', 'NOTE', 'STATS', 'DASHBOARD']),
    ('en', ['PLAN', 'GRADES', 'STATS', 'DASHBOARD']),
  ]) {
    testWidgets('Ecranele incap si cu text marit 130% ($lang)', (tester) async {
      await pumpApp(tester, textScale: 1.3, lang: lang);
      for (final tab in tabs) {
        await tester.tap(find.text(tab));
        await tester.pump(const Duration(milliseconds: 300));
      }
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    });
  }

  testWidgets('Telefon in alta limba: aplicatia porneste in engleza',
      (tester) async {
    await pumpApp(tester, lang: 'de');
    expect(find.text('START STUDYING'), findsOneWidget);
    expect(find.text('ÎNCEPE SĂ ÎNVEȚI'), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Limba din Setari are prioritate si se schimba pe loc',
      (tester) async {
    await pumpApp(tester, lang: 'en', setting: 'ro');
    expect(find.text('ÎNCEPE SĂ ÎNVEȚI'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.settings_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Setări'), findsOneWidget);
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    expect(find.text('START STUDYING'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Fisele se deschid in engleza fara overflow', (tester) async {
    await pumpApp(tester, lang: 'en');
    Future<void> open(String button, String expected) async {
      await tester.tap(find.text(button));
      await tester.pumpAndSettle();
      expect(find.text(expected), findsWidgets);
      expect(tester.takeException(), isNull);
      await tester.tap(find.byIcon(Icons.close_rounded).first);
      await tester.pumpAndSettle();
    }

    await open('START STUDYING', 'Study session');
    await tester.tap(find.text('PLAN'));
    await tester.pumpAndSettle();
    await open('Add exam', 'Make me a study plan');
    await tester.tap(find.text('GRADES'));
    await tester.pumpAndSettle();
    await open('Manual grade', 'Written');
    await tester.pumpWidget(const SizedBox());
  });

  test('Pluralul in romana si engleza', () {
    final ro = lookupAppLocalizations(const Locale('ro'));
    final en = lookupAppLocalizations(const Locale('en'));
    expect([1, 4, 20].map(ro.dayCount), ['1 zi', '4 zile', '20 de zile']);
    expect([1, 4, 20].map(en.dayCount), ['1 day', '4 days', '20 days']);
  });

  test('Traducerile au aceleasi chei', () {
    Set<String> keys(String l) => (jsonDecode(
                File('lib/l10n/app_$l.arb').readAsStringSync())
            as Map<String, dynamic>)
        .keys
        .where((k) => !k.startsWith('@'))
        .toSet();
    expect(keys('en'), keys('ro'));
  });
}
