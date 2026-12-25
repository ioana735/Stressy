// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navPlan => 'Plan';

  @override
  String get navGrades => 'Note';

  @override
  String get navStats => 'Stats';

  @override
  String get save => 'Salvează';

  @override
  String get cancel => 'Anulează';

  @override
  String get delete => 'Șterge';

  @override
  String get add => 'Adaugă';

  @override
  String get done => 'Gata';

  @override
  String get today => 'Azi';

  @override
  String get todayCaps => 'AZI';

  @override
  String get tomorrow => 'Mâine';

  @override
  String get yesterday => 'Ieri';

  @override
  String get past => 'trecut';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de zile',
      few: '$n zile',
      one: '1 zi',
    );
    return '$_temp0';
  }

  @override
  String inDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'în $n de zile',
      few: 'în $n zile',
      one: 'în 1 zi',
    );
    return '$_temp0';
  }

  @override
  String get exams => 'Examene';

  @override
  String sessionSaved(String duration) {
    return 'Sesiune salvată: $duration ✅';
  }

  @override
  String nowStudying(String subject) {
    return 'Acum studiezi: $subject 📚';
  }

  @override
  String studying(String subject) {
    return 'Studiezi: $subject';
  }

  @override
  String get generalSubject => 'general';

  @override
  String get breakTitle => 'Pauză! ☕';

  @override
  String get breakOverTitle => 'Pauza s-a încheiat 📚';

  @override
  String get breakBody => 'Odihnește-te puțin.';

  @override
  String get breakOverBody => 'Înapoi la treabă — hai că poți!';

  @override
  String get breakSnack => '☕ Pauză! Odihnește-te.';

  @override
  String get breakOverSnack => '📚 Pauza s-a încheiat — înapoi la treabă!';

  @override
  String sessionFinished(String duration) {
    return 'Sesiune terminată! 🎉 ($duration)';
  }

  @override
  String get goalReached => 'Felicitări! Ți-ai atins obiectivul de azi. 🎉';

  @override
  String goalProgress(int pct) {
    return 'Concentrează-te. Ești la $pct% din obiectivul zilnic.';
  }

  @override
  String get switchAction => '• Schimbă';

  @override
  String get streak => 'Streak';

  @override
  String get total => 'Total';

  @override
  String get weeklyProgress => 'Progres săptămânal';

  @override
  String pctOfGoal(int pct) {
    return '$pct% obiectiv';
  }

  @override
  String get goalPicker => '🎯 Obiectiv:';

  @override
  String get seeAll => 'Vezi tot';

  @override
  String studyPerDay(int hours) {
    return '${hours}h/zi de studiu';
  }

  @override
  String get noPlanWarning => '⚠️ Fără plan — apasă să faci unul';

  @override
  String get todayTodo => 'Azi ai de făcut';

  @override
  String get outsidePlan => 'În afara planului';

  @override
  String get startStudying => 'ÎNCEPE SĂ ÎNVEȚI';

  @override
  String breakTimer(String time) {
    return 'PAUZĂ • $time';
  }

  @override
  String stopTimer(String time) {
    return 'STOP • $time';
  }

  @override
  String get studySession => 'Sesiune de studiu';

  @override
  String get subjectOptional => 'MATERIE (opțional)';

  @override
  String get sessionSubjectHint => 'ex. Matematică, Programare...';

  @override
  String get fromTodaysPlan => 'Din planul de azi:';

  @override
  String get howStudy => 'CUM VREI SĂ ÎNVEȚI?';

  @override
  String get timer => 'Timer';

  @override
  String get timerDesc => 'Numărătoare inversă până termini timpul ales';

  @override
  String get stopwatch => 'Cronometru';

  @override
  String get stopwatchDesc => 'Numără în sus — te oprești când vrei';

  @override
  String get howMuchStudied => 'CÂT AI STUDIAT?';

  @override
  String get howLong => 'CÂT TIMP?';

  @override
  String get hours => 'Ore';

  @override
  String get minutes => 'Minute';

  @override
  String get breaks => 'Pauze';

  @override
  String get workFor => 'Lucrezi';

  @override
  String get breakFor => 'Pauză';

  @override
  String get startSession => 'Începe sesiunea';

  @override
  String get switchTo => 'Pe ce comuți?';

  @override
  String get todaysTasks => 'Task-urile de azi:';

  @override
  String get now => 'acum';

  @override
  String get orTypeSubject => 'Sau scrie o materie:';

  @override
  String get switchSubjectHint => 'ex. Română';

  @override
  String get switchButton => 'Comută';

  @override
  String get planSubtitle => 'Planifică-ți din timp ce și cât studiezi.';

  @override
  String get calendarLegend => '● Fiecare punct colorat = un examen';

  @override
  String get addExam => 'Adaugă examen';

  @override
  String get editExam => 'Editează examen';

  @override
  String get noExams => 'Pune-ți examenele pe calendar.';

  @override
  String get noBlocks => 'Niciun bloc planificat pentru această zi.';

  @override
  String get calendarDownloaded =>
      'Calendar descărcat — deschide-l ca să-l adaugi 📅';

  @override
  String get calendarExportFailed =>
      'Nu am putut exporta calendarul. Încearcă din nou.';

  @override
  String get examUpdated => 'Examen actualizat ✏️';

  @override
  String get examAdded => 'Examen adăugat 📅';

  @override
  String get subjectOrName => 'MATERIE / NUME';

  @override
  String get examNameHint => 'ex. Analiză Matematică';

  @override
  String get typeCaps => 'TIP';

  @override
  String get customKindHint => 'Scrie tu (ex. Prezentare, Laborator...)';

  @override
  String get formatCaps => 'FORMĂ';

  @override
  String get colorCaps => 'CULOARE';

  @override
  String get random => 'Random';

  @override
  String get dateCaps => 'DATA';

  @override
  String get timeCaps => 'ORA';

  @override
  String get makePlan => 'Fă-mi un plan de învățat';

  @override
  String get hoursPerDay => 'Ore pe zi:';

  @override
  String get startStudyFrom => 'ÎNCEP SĂ ÎNVĂȚ DIN';

  @override
  String get dailyTask => 'CE AI DE FĂCUT ÎN FIECARE ZI (opțional)';

  @override
  String get dailyTaskHint => 'ex. Cap. 3-5 + exerciții';

  @override
  String get showsInGrades => 'APARE LA NOTE';

  @override
  String get groupingInfo =>
      'Se grupează automat cu alte examene care au exact același nume mai sus.';

  @override
  String get yearCaps => 'AN';

  @override
  String get semesterCaps => 'SEMESTRU';

  @override
  String get creditsCaps => 'CREDITE';

  @override
  String get weightCaps => 'CÂT CONTEAZĂ ÎN NOTĂ';

  @override
  String get averageInfo => 'Media se calculează aritmetic din toate notele.';

  @override
  String get gradeIfAny => 'Nota (dacă ai luat-o):';

  @override
  String get gradeExample => 'ex. 9.50';

  @override
  String get saveChanges => 'Salvează modificările';

  @override
  String get saveExam => 'Salvează examenul';

  @override
  String get deleteExamButton => '🗑️  Șterge examenul';

  @override
  String get kindExam => 'Examen';

  @override
  String get kindTest => 'Test';

  @override
  String get kindOther => 'Altele';

  @override
  String get formatWritten => 'Scris';

  @override
  String get formatOral => 'Oral';

  @override
  String get styleSpaced => 'Distribuit';

  @override
  String get styleCramming => 'Intensiv';

  @override
  String get styleSpacedDesc =>
      'Cam la fel în fiecare zi — constant, cu revizuiri.';

  @override
  String get styleCrammingDesc =>
      'Mai puțin la început, tot mai mult aproape de examen.';

  @override
  String get manuallyChecked => 'Bifat manual';

  @override
  String get gradesTitle => 'Note';

  @override
  String get manualGrade => 'Notă manuală';

  @override
  String gradesMode(String mode) {
    return 'Mod: $mode · schimbă din Setări';
  }

  @override
  String get university => 'Facultate';

  @override
  String get highSchool => 'Liceu';

  @override
  String get gradesLegend =>
      '🔗 = notă din examen (adăugată din Plan) · restul le adaugi manual aici';

  @override
  String get all => 'Toate';

  @override
  String yearSemester(int year, int semester) {
    return 'An $year · Sem $semester';
  }

  @override
  String get weightedAverage => 'Media ponderată (credite)';

  @override
  String get overallAverage => 'Media generală';

  @override
  String creditCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de credite',
      few: '$n credite',
      one: '1 credit',
    );
    return '$_temp0';
  }

  @override
  String get addFirstGrade => 'Adaugă prima materie cu nota ta.';

  @override
  String fromPlan(String details) {
    return '$details · din Plan';
  }

  @override
  String componentCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n de componente',
      few: '$n componente',
      one: '1 componentă',
    );
    return '$_temp0';
  }

  @override
  String deleteQuestion(String name) {
    return 'Ștergi „$name\"?';
  }

  @override
  String deleteExamGroup(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'Toate cele $n de examene legate de această materie dispar din Plan și din Note, definitiv.',
      few:
          'Toate cele $n examene legate de această materie dispar din Plan și din Note, definitiv.',
      one: 'Examenul și nota lui dispar din Plan și din Note, definitiv.',
    );
    return '$_temp0';
  }

  @override
  String get component => 'Componentă';

  @override
  String get editGrade => 'Editează nota';

  @override
  String get addGradeTitle => 'Adaugă notă';

  @override
  String get addGradeButton => 'Adaugă nota';

  @override
  String get subjectCaps => 'MATERIE';

  @override
  String get gradeSubjectHint => 'ex. Matematică';

  @override
  String get subjectRequired => 'Completează materia ca să salvezi nota.';

  @override
  String get year => 'An';

  @override
  String get credits => 'Credite';

  @override
  String get subjectGrades => 'Notele la această materie';

  @override
  String get subjectAverageInfo =>
      'Media materiei = media aritmetică a notelor.';

  @override
  String get gradeFromComponents => 'Notă din componente (%)';

  @override
  String get gradeColon => 'Nota:';

  @override
  String totalPct(int pct) {
    return 'Total: $pct%';
  }

  @override
  String get name => 'Nume';

  @override
  String get grade => 'Notă';

  @override
  String gradesFor(String subject) {
    return 'Note — $subject';
  }

  @override
  String get examGradesInfo =>
      'Nume, notă și procent — editabile direct de aici.';

  @override
  String get settings => 'Setări';

  @override
  String get settingsSubtitle =>
      'Gestionează obiectivele și reminderele zilnice.';

  @override
  String get appearanceCaps => 'ASPECT';

  @override
  String get darkMode => 'Mod întunecat';

  @override
  String get languageCaps => 'LIMBĂ';

  @override
  String get languageAuto => 'Automat';

  @override
  String get dailyGoalCaps => 'OBIECTIV ZILNIC';

  @override
  String get goalTip =>
      'Un obiectiv realist te ajută să menții focusul fără burnout.';

  @override
  String get gradeModeCaps => 'MOD NOTE';

  @override
  String get remindersCaps => 'REMINDERE';

  @override
  String get reminderTimes => 'Orele la care vrei notificări';

  @override
  String get reminderInfo =>
      'Primești câte o notificare în fiecare zi, la orele alese. Poți pune câte vrei.';

  @override
  String get noReminders => 'Nicio oră — apasă „Adaugă\".';

  @override
  String get streakWarning => 'Avertizare streak';

  @override
  String get streakWarningDesc => 'Când streak-ul e pe cale să expire (21:30)';

  @override
  String get testWeb => 'Pe web notificările nu apar — testează pe telefon.';

  @override
  String get testBlocked =>
      '🚫 Permisiunea e blocată — activeaz-o din Settings → Notifications → Stressy.';

  @override
  String get testComing => '🔔 Vine în 10 secunde (poți închide app-ul).';

  @override
  String get testNotification => 'Test notificare';

  @override
  String get remindersPhoneOnly =>
      '⚠️ Reminderele funcționează doar pe telefon (Android/iOS), nu pe web.';

  @override
  String get backupCaps => 'BACKUP DATE';

  @override
  String get backupInfo =>
      'Salvează un backup înainte să ștergi/reinstalezi aplicația. Datele nu se sincronizează automat.';

  @override
  String get exportData => 'Exportă datele';

  @override
  String get importData => 'Importă datele';

  @override
  String get backupCopied => 'Backup copiat ✅';

  @override
  String get backupCopiedInfo =>
      'Am copiat backup-ul în clipboard. Lipește-l undeva sigur (Notițe, email, mesaj către tine). Ca să restaurezi, apeși „Importă datele\" și lipești textul.';

  @override
  String get importBackup => 'Importă backup';

  @override
  String get importWarning =>
      'Lipește aici backup-ul salvat. ⚠️ Va înlocui datele actuale.';

  @override
  String get pasteBackup => 'Lipește backup-ul...';

  @override
  String get import => 'Importă';

  @override
  String get importOk => 'Datele au fost restaurate! 🎉';

  @override
  String get importFailed => 'Backup invalid — verifică textul.';

  @override
  String get statsTitle => 'Statistici';

  @override
  String get overallCaps => 'PERFORMANȚĂ GENERALĂ';

  @override
  String get totalFocusCaps => 'TIMP TOTAL DE FOCUS';

  @override
  String get activeDaysCaps => 'ZILE ACTIVE';

  @override
  String get bestDayCaps => 'CEA MAI BUNĂ ZI';

  @override
  String get studyMore => 'Ai nevoie să înveți mai mult la';

  @override
  String get passAll => 'Perfect! Le-ai trecut pe toate. 🏆';

  @override
  String get passGood => 'Bravo! Te descurci bine. 💪';

  @override
  String get passLow => 'Nu renunța — urmează mai bine. 💜';

  @override
  String get passRateCaps => 'PROMOVABILITATE';

  @override
  String passedOf(int passed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$passed din $total de materii',
      few: '$passed din $total materii',
      one: '$passed din 1 materie',
    );
    return '$_temp0';
  }

  @override
  String get resultLabel => 'rezultat';

  @override
  String get congrats => 'Felicitări! 🎉';

  @override
  String get itsOk => 'O să fie bine!';

  @override
  String get examPassed => 'Ai trecut examenul! Munca ta a dat roade. 🌟';

  @override
  String get examFailed =>
      'Nu-i nimic — data viitoare reușești. Fiecare încercare te face mai bun. 💜';

  @override
  String get thanks => 'Mulțumesc! 🎊';

  @override
  String get moveOn => 'Merg mai departe';

  @override
  String get channelName => 'Remindere de studiu';

  @override
  String get channelDesc => 'Notificări care îți amintesc să înveți';

  @override
  String get dailyTitle => 'Timpul de studiu! 📚';

  @override
  String dailyBody(int minutes) {
    return 'Hai să bifezi obiectivul de azi ($minutes min).';
  }

  @override
  String get streakTitle => 'Atenție la streak! 🔥';

  @override
  String streakBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Ai un streak de $n de zile. Nu-l rupe acum!',
      few: 'Ai un streak de $n zile. Nu-l rupe acum!',
      one: 'Ai un streak de 1 zi. Nu-l rupe acum!',
    );
    return '$_temp0';
  }

  @override
  String examReminderTitle(String exam) {
    return 'Studiază pentru $exam 📖';
  }

  @override
  String get examToday => 'Azi e examenul! Mult succes! 🍀';

  @override
  String examDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Mai sunt $n de zile până la examen.',
      few: 'Mai sunt $n zile până la examen.',
      one: 'Mai e 1 zi până la examen.',
    );
    return '$_temp0';
  }

  @override
  String get testNowTitle => 'Test reminder 🔔';

  @override
  String get testNowBody => 'Așa vor arăta reminderele.';

  @override
  String get testLaterBody => 'Notificările funcționează! Hai la învățat 📚';

  @override
  String icsExamDesc(String format) {
    return 'Examen ($format) — mult succes!';
  }

  @override
  String icsStudy(String subject) {
    return 'Studiază: $subject';
  }

  @override
  String icsSessionFor(String exam) {
    return 'Sesiune pentru $exam.';
  }
}
