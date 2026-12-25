import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:stressy/data/notification_service.dart';
import 'package:stressy/data/storage_service.dart';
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

  Future<void> pumpApp(WidgetTester tester, {double textScale = 1}) async {
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    tester.view.physicalSize = const Size(360 * 3, 800 * 3);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({
      'settings': jsonEncode({'universityGrades': true}),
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

  testWidgets('Ecranele incap si cu text marit (130%)', (tester) async {
    await pumpApp(tester, textScale: 1.3);
    for (final tab in ['PLAN', 'NOTE', 'STATS', 'DASHBOARD']) {
      await tester.tap(find.text(tab));
      await tester.pump(const Duration(milliseconds: 300));
    }
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox());
  });
}
