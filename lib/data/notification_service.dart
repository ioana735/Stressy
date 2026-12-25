import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../l10n/l10n.dart';
import '../models/exam.dart';
import '../models/tracker_settings.dart';

/// Notificari locale (fara backend). Programeaza reminderele de studiu.
///
/// IMPORTANT: notificarile locale NU functioneaza pe web (Chrome). Merg doar
/// pe Android / iOS. Pe web, metodele de aici sunt no-op ca sa nu crape app-ul.
class NotificationService {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _ready = false;
  bool? _permissionGranted;

  // ID-uri fixe ca sa putem rescrie/anula reminderele.
  static const _idDaily = 100; // remindere zilnice: 100..149
  static const _idStreak = 190;

  static NotificationDetails _details(AppLocalizations l10n) =>
      NotificationDetails(
    android: AndroidNotificationDetails(
      'study_reminders',
      l10n.channelName,
      channelDescription: l10n.channelDesc,
      importance: Importance.high,
      priority: Priority.high,
    ),
    // fara astea, iOS NU arata notificarea cat timp aplicatia e deschisa
    // (exact cazul butonului "Test notificare").
    iOS: const DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    ),
  );

  Future<void> init() async {
    if (kIsWeb) return;
    tz.initializeTimeZones();
    // seteaza fusul orar al dispozitivului (altfel reminderele suna la ora gresita)
    try {
      final tzInfo = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(tzInfo.identifier));
    } catch (_) {
      // fallback: ramane default
    }
    const android = AndroidInitializationSettings('ic_notification');
    const ios = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      defaultPresentAlert: true,
      defaultPresentBadge: true,
      defaultPresentSound: true,
    );
    await _plugin.initialize(
        const InitializationSettings(android: android, iOS: ios));

    // cere permisiuni (Android 13+ / iOS)
    final androidGranted = await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
    final iosGranted = await _plugin
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);
    _permissionGranted = androidGranted ?? iosGranted;

    _ready = true;
  }

  /// null = necunoscut (web / inca neinitializat), altfel true/false.
  bool? get permissionGranted => _permissionGranted;

  /// (Re)programeaza toate reminderele pe baza setarilor.
  /// [studiedToday] / [streak] influenteaza mementourile conditionate.
  Future<void> reschedule(
    TrackerSettings s, {
    required bool studiedToday,
    required int streak,
    List<Exam> exams = const [],
  }) async {
    if (kIsWeb || !_ready) return;
    final l10n = l10nFor(s);
    await _plugin.cancelAll();
    await _scheduleExams(s, exams, l10n);

    // cate o notificare zilnica pentru fiecare ora aleasa de user
    var id = _idDaily;
    for (final t in s.reminderTimes) {
      await _scheduleDaily(
        l10n,
        id++,
        t ~/ 60,
        t % 60,
        l10n.dailyTitle,
        l10n.dailyBody(s.dailyGoalMinutes),
      );
    }

    if (s.streakWarning && streak > 0 && !studiedToday) {
      await _scheduleDaily(
        l10n,
        _idStreak,
        21,
        30,
        l10n.streakTitle,
        l10n.streakBody(streak),
      );
    }
  }

  /// Programeaza remindere zilnice pentru fiecare examen, de la [Exam.notifyFrom]
  /// pana in ziua examenului, la ora principala de reminder.
  Future<void> _scheduleExams(
      TrackerSettings s, List<Exam> exams, AppLocalizations l10n) async {
    final hour = s.primaryHour;
    final minute = s.primaryMinute;
    final now = tz.TZDateTime.now(tz.local);

    // ID-uri separate de reminderele generice, cate un bloc rezervat per
    // examen (200..899) ca un examen cu multe zile sa nu ii lase pe
    // urmatoarele fara notificari.
    const rangeStart = 200;
    const rangeEnd = 900;
    const perExam = 45;
    final slot = ((rangeEnd - rangeStart) / perExam).floor().clamp(1, 999);

    for (var ei = 0; ei < exams.length && ei < slot; ei++) {
      final exam = exams[ei];
      var id = rangeStart + ei * perExam;
      final idLimit = (rangeStart + (ei + 1) * perExam).clamp(0, rangeEnd);
      final start = exam.notifyFrom ?? now;
      var day = tz.TZDateTime(
          tz.local, start.year, start.month, start.day, hour, minute);
      final examDay = tz.TZDateTime(tz.local, exam.dateTime.year,
          exam.dateTime.month, exam.dateTime.day, hour, minute);

      // maxim 45 de notificari per examen (siguranta)
      var count = 0;
      while (!day.isAfter(examDay) && count < perExam && id < idLimit) {
        if (day.isAfter(now)) {
          final daysLeft = examDay.difference(day).inDays;
          await _plugin.zonedSchedule(
            id++,
            l10n.examReminderTitle(exam.name),
            daysLeft == 0
                ? l10n.examToday
                : l10n.examDaysLeft(daysLeft),
            day,
            _details(l10n),
            androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
            uiLocalNotificationDateInterpretation:
                UILocalNotificationDateInterpretation.absoluteTime,
          );
          count++;
        }
        day = day.add(const Duration(days: 1));
      }
    }
  }

  Future<void> _scheduleDaily(AppLocalizations l10n,
      int id, int hour, int minute, String title, String body) async {
    await _plugin.zonedSchedule(
      id,
      title,
      body,
      _nextInstanceOf(hour, minute),
      _details(l10n),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time, // se repeta zilnic
    );
  }

  tz.TZDateTime _nextInstanceOf(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled =
        tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  /// Notificare imediata (ex. test din ecranul de setari).
  Future<void> showNow(
      AppLocalizations l10n, String title, String body) async {
    if (kIsWeb || !_ready) return;
    await _plugin.show(1, title, body, _details(l10n));
  }

  /// Programeaza o notificare de test peste [seconds] secunde (ca sa vezi ca
  /// merge chiar si cu app-ul inchis).
  Future<void> scheduleTest(AppLocalizations l10n, {int seconds = 10}) async {
    if (kIsWeb || !_ready) return;
    final when = tz.TZDateTime.now(tz.local).add(Duration(seconds: seconds));
    await _plugin.zonedSchedule(
      99,
      'Stressy 🔔',
      l10n.testLaterBody,
      when,
      _details(l10n),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  bool get ready => _ready;

  Future<void> cancelAll() async {
    if (kIsWeb || !_ready) return;
    await _plugin.cancelAll();
  }
}
