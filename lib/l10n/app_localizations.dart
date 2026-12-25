import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ro.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ro')
  ];

  /// No description provided for @navDashboard.
  ///
  /// In ro, this message translates to:
  /// **'Dashboard'**
  String get navDashboard;

  /// No description provided for @navPlan.
  ///
  /// In ro, this message translates to:
  /// **'Plan'**
  String get navPlan;

  /// No description provided for @navGrades.
  ///
  /// In ro, this message translates to:
  /// **'Note'**
  String get navGrades;

  /// No description provided for @navStats.
  ///
  /// In ro, this message translates to:
  /// **'Stats'**
  String get navStats;

  /// No description provided for @save.
  ///
  /// In ro, this message translates to:
  /// **'Salvează'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In ro, this message translates to:
  /// **'Anulează'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In ro, this message translates to:
  /// **'Șterge'**
  String get delete;

  /// No description provided for @add.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă'**
  String get add;

  /// No description provided for @done.
  ///
  /// In ro, this message translates to:
  /// **'Gata'**
  String get done;

  /// No description provided for @today.
  ///
  /// In ro, this message translates to:
  /// **'Azi'**
  String get today;

  /// No description provided for @todayCaps.
  ///
  /// In ro, this message translates to:
  /// **'AZI'**
  String get todayCaps;

  /// No description provided for @tomorrow.
  ///
  /// In ro, this message translates to:
  /// **'Mâine'**
  String get tomorrow;

  /// No description provided for @yesterday.
  ///
  /// In ro, this message translates to:
  /// **'Ieri'**
  String get yesterday;

  /// No description provided for @past.
  ///
  /// In ro, this message translates to:
  /// **'trecut'**
  String get past;

  /// No description provided for @dayCount.
  ///
  /// In ro, this message translates to:
  /// **'{n, plural, one{1 zi} few{{n} zile} other{{n} de zile}}'**
  String dayCount(int n);

  /// No description provided for @inDays.
  ///
  /// In ro, this message translates to:
  /// **'{n, plural, one{în 1 zi} few{în {n} zile} other{în {n} de zile}}'**
  String inDays(int n);

  /// No description provided for @exams.
  ///
  /// In ro, this message translates to:
  /// **'Examene'**
  String get exams;

  /// No description provided for @sessionSaved.
  ///
  /// In ro, this message translates to:
  /// **'Sesiune salvată: {duration} ✅'**
  String sessionSaved(String duration);

  /// No description provided for @nowStudying.
  ///
  /// In ro, this message translates to:
  /// **'Acum studiezi: {subject} 📚'**
  String nowStudying(String subject);

  /// No description provided for @studying.
  ///
  /// In ro, this message translates to:
  /// **'Studiezi: {subject}'**
  String studying(String subject);

  /// No description provided for @generalSubject.
  ///
  /// In ro, this message translates to:
  /// **'general'**
  String get generalSubject;

  /// No description provided for @breakTitle.
  ///
  /// In ro, this message translates to:
  /// **'Pauză! ☕'**
  String get breakTitle;

  /// No description provided for @breakOverTitle.
  ///
  /// In ro, this message translates to:
  /// **'Pauza s-a încheiat 📚'**
  String get breakOverTitle;

  /// No description provided for @breakBody.
  ///
  /// In ro, this message translates to:
  /// **'Odihnește-te puțin.'**
  String get breakBody;

  /// No description provided for @breakOverBody.
  ///
  /// In ro, this message translates to:
  /// **'Înapoi la treabă — hai că poți!'**
  String get breakOverBody;

  /// No description provided for @breakSnack.
  ///
  /// In ro, this message translates to:
  /// **'☕ Pauză! Odihnește-te.'**
  String get breakSnack;

  /// No description provided for @breakOverSnack.
  ///
  /// In ro, this message translates to:
  /// **'📚 Pauza s-a încheiat — înapoi la treabă!'**
  String get breakOverSnack;

  /// No description provided for @sessionFinished.
  ///
  /// In ro, this message translates to:
  /// **'Sesiune terminată! 🎉 ({duration})'**
  String sessionFinished(String duration);

  /// No description provided for @goalReached.
  ///
  /// In ro, this message translates to:
  /// **'Felicitări! Ți-ai atins obiectivul de azi. 🎉'**
  String get goalReached;

  /// No description provided for @goalProgress.
  ///
  /// In ro, this message translates to:
  /// **'Concentrează-te. Ești la {pct}% din obiectivul zilnic.'**
  String goalProgress(int pct);

  /// No description provided for @switchAction.
  ///
  /// In ro, this message translates to:
  /// **'• Schimbă'**
  String get switchAction;

  /// No description provided for @streak.
  ///
  /// In ro, this message translates to:
  /// **'Streak'**
  String get streak;

  /// No description provided for @total.
  ///
  /// In ro, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @weeklyProgress.
  ///
  /// In ro, this message translates to:
  /// **'Progres săptămânal'**
  String get weeklyProgress;

  /// No description provided for @pctOfGoal.
  ///
  /// In ro, this message translates to:
  /// **'{pct}% obiectiv'**
  String pctOfGoal(int pct);

  /// No description provided for @goalPicker.
  ///
  /// In ro, this message translates to:
  /// **'🎯 Obiectiv:'**
  String get goalPicker;

  /// No description provided for @seeAll.
  ///
  /// In ro, this message translates to:
  /// **'Vezi tot'**
  String get seeAll;

  /// No description provided for @studyPerDay.
  ///
  /// In ro, this message translates to:
  /// **'{hours}h/zi de studiu'**
  String studyPerDay(int hours);

  /// No description provided for @noPlanWarning.
  ///
  /// In ro, this message translates to:
  /// **'⚠️ Fără plan — apasă să faci unul'**
  String get noPlanWarning;

  /// No description provided for @todayTodo.
  ///
  /// In ro, this message translates to:
  /// **'Azi ai de făcut'**
  String get todayTodo;

  /// No description provided for @outsidePlan.
  ///
  /// In ro, this message translates to:
  /// **'În afara planului'**
  String get outsidePlan;

  /// No description provided for @startStudying.
  ///
  /// In ro, this message translates to:
  /// **'ÎNCEPE SĂ ÎNVEȚI'**
  String get startStudying;

  /// No description provided for @breakTimer.
  ///
  /// In ro, this message translates to:
  /// **'PAUZĂ • {time}'**
  String breakTimer(String time);

  /// No description provided for @stopTimer.
  ///
  /// In ro, this message translates to:
  /// **'STOP • {time}'**
  String stopTimer(String time);

  /// No description provided for @studySession.
  ///
  /// In ro, this message translates to:
  /// **'Sesiune de studiu'**
  String get studySession;

  /// No description provided for @subjectOptional.
  ///
  /// In ro, this message translates to:
  /// **'MATERIE (opțional)'**
  String get subjectOptional;

  /// No description provided for @sessionSubjectHint.
  ///
  /// In ro, this message translates to:
  /// **'ex. Matematică, Programare...'**
  String get sessionSubjectHint;

  /// No description provided for @fromTodaysPlan.
  ///
  /// In ro, this message translates to:
  /// **'Din planul de azi:'**
  String get fromTodaysPlan;

  /// No description provided for @howStudy.
  ///
  /// In ro, this message translates to:
  /// **'CUM VREI SĂ ÎNVEȚI?'**
  String get howStudy;

  /// No description provided for @timer.
  ///
  /// In ro, this message translates to:
  /// **'Timer'**
  String get timer;

  /// No description provided for @timerDesc.
  ///
  /// In ro, this message translates to:
  /// **'Numărătoare inversă până termini timpul ales'**
  String get timerDesc;

  /// No description provided for @stopwatch.
  ///
  /// In ro, this message translates to:
  /// **'Cronometru'**
  String get stopwatch;

  /// No description provided for @stopwatchDesc.
  ///
  /// In ro, this message translates to:
  /// **'Numără în sus — te oprești când vrei'**
  String get stopwatchDesc;

  /// No description provided for @howMuchStudied.
  ///
  /// In ro, this message translates to:
  /// **'CÂT AI STUDIAT?'**
  String get howMuchStudied;

  /// No description provided for @howLong.
  ///
  /// In ro, this message translates to:
  /// **'CÂT TIMP?'**
  String get howLong;

  /// No description provided for @hours.
  ///
  /// In ro, this message translates to:
  /// **'Ore'**
  String get hours;

  /// No description provided for @minutes.
  ///
  /// In ro, this message translates to:
  /// **'Minute'**
  String get minutes;

  /// No description provided for @breaks.
  ///
  /// In ro, this message translates to:
  /// **'Pauze'**
  String get breaks;

  /// No description provided for @workFor.
  ///
  /// In ro, this message translates to:
  /// **'Lucrezi'**
  String get workFor;

  /// No description provided for @breakFor.
  ///
  /// In ro, this message translates to:
  /// **'Pauză'**
  String get breakFor;

  /// No description provided for @startSession.
  ///
  /// In ro, this message translates to:
  /// **'Începe sesiunea'**
  String get startSession;

  /// No description provided for @switchTo.
  ///
  /// In ro, this message translates to:
  /// **'Pe ce comuți?'**
  String get switchTo;

  /// No description provided for @todaysTasks.
  ///
  /// In ro, this message translates to:
  /// **'Task-urile de azi:'**
  String get todaysTasks;

  /// No description provided for @now.
  ///
  /// In ro, this message translates to:
  /// **'acum'**
  String get now;

  /// No description provided for @orTypeSubject.
  ///
  /// In ro, this message translates to:
  /// **'Sau scrie o materie:'**
  String get orTypeSubject;

  /// No description provided for @switchSubjectHint.
  ///
  /// In ro, this message translates to:
  /// **'ex. Română'**
  String get switchSubjectHint;

  /// No description provided for @switchButton.
  ///
  /// In ro, this message translates to:
  /// **'Comută'**
  String get switchButton;

  /// No description provided for @planSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Planifică-ți din timp ce și cât studiezi.'**
  String get planSubtitle;

  /// No description provided for @calendarLegend.
  ///
  /// In ro, this message translates to:
  /// **'● Fiecare punct colorat = un examen'**
  String get calendarLegend;

  /// No description provided for @addExam.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă examen'**
  String get addExam;

  /// No description provided for @editExam.
  ///
  /// In ro, this message translates to:
  /// **'Editează examen'**
  String get editExam;

  /// No description provided for @noExams.
  ///
  /// In ro, this message translates to:
  /// **'Pune-ți examenele pe calendar.'**
  String get noExams;

  /// No description provided for @noBlocks.
  ///
  /// In ro, this message translates to:
  /// **'Niciun bloc planificat pentru această zi.'**
  String get noBlocks;

  /// No description provided for @calendarDownloaded.
  ///
  /// In ro, this message translates to:
  /// **'Calendar descărcat — deschide-l ca să-l adaugi 📅'**
  String get calendarDownloaded;

  /// No description provided for @calendarExportFailed.
  ///
  /// In ro, this message translates to:
  /// **'Nu am putut exporta calendarul. Încearcă din nou.'**
  String get calendarExportFailed;

  /// No description provided for @examUpdated.
  ///
  /// In ro, this message translates to:
  /// **'Examen actualizat ✏️'**
  String get examUpdated;

  /// No description provided for @examAdded.
  ///
  /// In ro, this message translates to:
  /// **'Examen adăugat 📅'**
  String get examAdded;

  /// No description provided for @subjectOrName.
  ///
  /// In ro, this message translates to:
  /// **'MATERIE / NUME'**
  String get subjectOrName;

  /// No description provided for @examNameHint.
  ///
  /// In ro, this message translates to:
  /// **'ex. Analiză Matematică'**
  String get examNameHint;

  /// No description provided for @typeCaps.
  ///
  /// In ro, this message translates to:
  /// **'TIP'**
  String get typeCaps;

  /// No description provided for @customKindHint.
  ///
  /// In ro, this message translates to:
  /// **'Scrie tu (ex. Prezentare, Laborator...)'**
  String get customKindHint;

  /// No description provided for @formatCaps.
  ///
  /// In ro, this message translates to:
  /// **'FORMĂ'**
  String get formatCaps;

  /// No description provided for @colorCaps.
  ///
  /// In ro, this message translates to:
  /// **'CULOARE'**
  String get colorCaps;

  /// No description provided for @random.
  ///
  /// In ro, this message translates to:
  /// **'Random'**
  String get random;

  /// No description provided for @dateCaps.
  ///
  /// In ro, this message translates to:
  /// **'DATA'**
  String get dateCaps;

  /// No description provided for @timeCaps.
  ///
  /// In ro, this message translates to:
  /// **'ORA'**
  String get timeCaps;

  /// No description provided for @makePlan.
  ///
  /// In ro, this message translates to:
  /// **'Fă-mi un plan de învățat'**
  String get makePlan;

  /// No description provided for @hoursPerDay.
  ///
  /// In ro, this message translates to:
  /// **'Ore pe zi:'**
  String get hoursPerDay;

  /// No description provided for @startStudyFrom.
  ///
  /// In ro, this message translates to:
  /// **'ÎNCEP SĂ ÎNVĂȚ DIN'**
  String get startStudyFrom;

  /// No description provided for @dailyTask.
  ///
  /// In ro, this message translates to:
  /// **'CE AI DE FĂCUT ÎN FIECARE ZI (opțional)'**
  String get dailyTask;

  /// No description provided for @dailyTaskHint.
  ///
  /// In ro, this message translates to:
  /// **'ex. Cap. 3-5 + exerciții'**
  String get dailyTaskHint;

  /// No description provided for @showsInGrades.
  ///
  /// In ro, this message translates to:
  /// **'APARE LA NOTE'**
  String get showsInGrades;

  /// No description provided for @groupingInfo.
  ///
  /// In ro, this message translates to:
  /// **'Se grupează automat cu alte examene care au exact același nume mai sus.'**
  String get groupingInfo;

  /// No description provided for @yearCaps.
  ///
  /// In ro, this message translates to:
  /// **'AN'**
  String get yearCaps;

  /// No description provided for @semesterCaps.
  ///
  /// In ro, this message translates to:
  /// **'SEMESTRU'**
  String get semesterCaps;

  /// No description provided for @creditsCaps.
  ///
  /// In ro, this message translates to:
  /// **'CREDITE'**
  String get creditsCaps;

  /// No description provided for @weightCaps.
  ///
  /// In ro, this message translates to:
  /// **'CÂT CONTEAZĂ ÎN NOTĂ'**
  String get weightCaps;

  /// No description provided for @averageInfo.
  ///
  /// In ro, this message translates to:
  /// **'Media se calculează aritmetic din toate notele.'**
  String get averageInfo;

  /// No description provided for @gradeIfAny.
  ///
  /// In ro, this message translates to:
  /// **'Nota (dacă ai luat-o):'**
  String get gradeIfAny;

  /// No description provided for @gradeExample.
  ///
  /// In ro, this message translates to:
  /// **'ex. 9.50'**
  String get gradeExample;

  /// No description provided for @saveChanges.
  ///
  /// In ro, this message translates to:
  /// **'Salvează modificările'**
  String get saveChanges;

  /// No description provided for @saveExam.
  ///
  /// In ro, this message translates to:
  /// **'Salvează examenul'**
  String get saveExam;

  /// No description provided for @deleteExamButton.
  ///
  /// In ro, this message translates to:
  /// **'🗑️  Șterge examenul'**
  String get deleteExamButton;

  /// No description provided for @kindExam.
  ///
  /// In ro, this message translates to:
  /// **'Examen'**
  String get kindExam;

  /// No description provided for @kindTest.
  ///
  /// In ro, this message translates to:
  /// **'Test'**
  String get kindTest;

  /// No description provided for @kindOther.
  ///
  /// In ro, this message translates to:
  /// **'Altele'**
  String get kindOther;

  /// No description provided for @formatWritten.
  ///
  /// In ro, this message translates to:
  /// **'Scris'**
  String get formatWritten;

  /// No description provided for @formatOral.
  ///
  /// In ro, this message translates to:
  /// **'Oral'**
  String get formatOral;

  /// No description provided for @styleSpaced.
  ///
  /// In ro, this message translates to:
  /// **'Distribuit'**
  String get styleSpaced;

  /// No description provided for @styleCramming.
  ///
  /// In ro, this message translates to:
  /// **'Intensiv'**
  String get styleCramming;

  /// No description provided for @styleSpacedDesc.
  ///
  /// In ro, this message translates to:
  /// **'Cam la fel în fiecare zi — constant, cu revizuiri.'**
  String get styleSpacedDesc;

  /// No description provided for @styleCrammingDesc.
  ///
  /// In ro, this message translates to:
  /// **'Mai puțin la început, tot mai mult aproape de examen.'**
  String get styleCrammingDesc;

  /// No description provided for @manuallyChecked.
  ///
  /// In ro, this message translates to:
  /// **'Bifat manual'**
  String get manuallyChecked;

  /// No description provided for @gradesTitle.
  ///
  /// In ro, this message translates to:
  /// **'Note'**
  String get gradesTitle;

  /// No description provided for @manualGrade.
  ///
  /// In ro, this message translates to:
  /// **'Notă manuală'**
  String get manualGrade;

  /// No description provided for @gradesMode.
  ///
  /// In ro, this message translates to:
  /// **'Mod: {mode} · schimbă din Setări'**
  String gradesMode(String mode);

  /// No description provided for @university.
  ///
  /// In ro, this message translates to:
  /// **'Facultate'**
  String get university;

  /// No description provided for @highSchool.
  ///
  /// In ro, this message translates to:
  /// **'Liceu'**
  String get highSchool;

  /// No description provided for @gradesLegend.
  ///
  /// In ro, this message translates to:
  /// **'🔗 = notă din examen (adăugată din Plan) · restul le adaugi manual aici'**
  String get gradesLegend;

  /// No description provided for @all.
  ///
  /// In ro, this message translates to:
  /// **'Toate'**
  String get all;

  /// No description provided for @yearSemester.
  ///
  /// In ro, this message translates to:
  /// **'An {year} · Sem {semester}'**
  String yearSemester(int year, int semester);

  /// No description provided for @weightedAverage.
  ///
  /// In ro, this message translates to:
  /// **'Media ponderată (credite)'**
  String get weightedAverage;

  /// No description provided for @overallAverage.
  ///
  /// In ro, this message translates to:
  /// **'Media generală'**
  String get overallAverage;

  /// No description provided for @creditCount.
  ///
  /// In ro, this message translates to:
  /// **'{n, plural, one{1 credit} few{{n} credite} other{{n} de credite}}'**
  String creditCount(int n);

  /// No description provided for @addFirstGrade.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă prima materie cu nota ta.'**
  String get addFirstGrade;

  /// No description provided for @fromPlan.
  ///
  /// In ro, this message translates to:
  /// **'{details} · din Plan'**
  String fromPlan(String details);

  /// No description provided for @componentCount.
  ///
  /// In ro, this message translates to:
  /// **'{n, plural, one{1 componentă} few{{n} componente} other{{n} de componente}}'**
  String componentCount(int n);

  /// No description provided for @deleteQuestion.
  ///
  /// In ro, this message translates to:
  /// **'Ștergi „{name}\"?'**
  String deleteQuestion(String name);

  /// No description provided for @deleteExamGroup.
  ///
  /// In ro, this message translates to:
  /// **'{n, plural, one{Examenul și nota lui dispar din Plan și din Note, definitiv.} few{Toate cele {n} examene legate de această materie dispar din Plan și din Note, definitiv.} other{Toate cele {n} de examene legate de această materie dispar din Plan și din Note, definitiv.}}'**
  String deleteExamGroup(int n);

  /// No description provided for @component.
  ///
  /// In ro, this message translates to:
  /// **'Componentă'**
  String get component;

  /// No description provided for @editGrade.
  ///
  /// In ro, this message translates to:
  /// **'Editează nota'**
  String get editGrade;

  /// No description provided for @addGradeTitle.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă notă'**
  String get addGradeTitle;

  /// No description provided for @addGradeButton.
  ///
  /// In ro, this message translates to:
  /// **'Adaugă nota'**
  String get addGradeButton;

  /// No description provided for @subjectCaps.
  ///
  /// In ro, this message translates to:
  /// **'MATERIE'**
  String get subjectCaps;

  /// No description provided for @gradeSubjectHint.
  ///
  /// In ro, this message translates to:
  /// **'ex. Matematică'**
  String get gradeSubjectHint;

  /// No description provided for @subjectRequired.
  ///
  /// In ro, this message translates to:
  /// **'Completează materia ca să salvezi nota.'**
  String get subjectRequired;

  /// No description provided for @year.
  ///
  /// In ro, this message translates to:
  /// **'An'**
  String get year;

  /// No description provided for @credits.
  ///
  /// In ro, this message translates to:
  /// **'Credite'**
  String get credits;

  /// No description provided for @subjectGrades.
  ///
  /// In ro, this message translates to:
  /// **'Notele la această materie'**
  String get subjectGrades;

  /// No description provided for @subjectAverageInfo.
  ///
  /// In ro, this message translates to:
  /// **'Media materiei = media aritmetică a notelor.'**
  String get subjectAverageInfo;

  /// No description provided for @gradeFromComponents.
  ///
  /// In ro, this message translates to:
  /// **'Notă din componente (%)'**
  String get gradeFromComponents;

  /// No description provided for @gradeColon.
  ///
  /// In ro, this message translates to:
  /// **'Nota:'**
  String get gradeColon;

  /// No description provided for @totalPct.
  ///
  /// In ro, this message translates to:
  /// **'Total: {pct}%'**
  String totalPct(int pct);

  /// No description provided for @name.
  ///
  /// In ro, this message translates to:
  /// **'Nume'**
  String get name;

  /// No description provided for @grade.
  ///
  /// In ro, this message translates to:
  /// **'Notă'**
  String get grade;

  /// No description provided for @gradesFor.
  ///
  /// In ro, this message translates to:
  /// **'Note — {subject}'**
  String gradesFor(String subject);

  /// No description provided for @examGradesInfo.
  ///
  /// In ro, this message translates to:
  /// **'Nume, notă și procent — editabile direct de aici.'**
  String get examGradesInfo;

  /// No description provided for @settings.
  ///
  /// In ro, this message translates to:
  /// **'Setări'**
  String get settings;

  /// No description provided for @settingsSubtitle.
  ///
  /// In ro, this message translates to:
  /// **'Gestionează obiectivele și reminderele zilnice.'**
  String get settingsSubtitle;

  /// No description provided for @appearanceCaps.
  ///
  /// In ro, this message translates to:
  /// **'ASPECT'**
  String get appearanceCaps;

  /// No description provided for @darkMode.
  ///
  /// In ro, this message translates to:
  /// **'Mod întunecat'**
  String get darkMode;

  /// No description provided for @languageCaps.
  ///
  /// In ro, this message translates to:
  /// **'LIMBĂ'**
  String get languageCaps;

  /// No description provided for @languageAuto.
  ///
  /// In ro, this message translates to:
  /// **'Automat'**
  String get languageAuto;

  /// No description provided for @dailyGoalCaps.
  ///
  /// In ro, this message translates to:
  /// **'OBIECTIV ZILNIC'**
  String get dailyGoalCaps;

  /// No description provided for @goalTip.
  ///
  /// In ro, this message translates to:
  /// **'Un obiectiv realist te ajută să menții focusul fără burnout.'**
  String get goalTip;

  /// No description provided for @gradeModeCaps.
  ///
  /// In ro, this message translates to:
  /// **'MOD NOTE'**
  String get gradeModeCaps;

  /// No description provided for @remindersCaps.
  ///
  /// In ro, this message translates to:
  /// **'REMINDERE'**
  String get remindersCaps;

  /// No description provided for @reminderTimes.
  ///
  /// In ro, this message translates to:
  /// **'Orele la care vrei notificări'**
  String get reminderTimes;

  /// No description provided for @reminderInfo.
  ///
  /// In ro, this message translates to:
  /// **'Primești câte o notificare în fiecare zi, la orele alese. Poți pune câte vrei.'**
  String get reminderInfo;

  /// No description provided for @noReminders.
  ///
  /// In ro, this message translates to:
  /// **'Nicio oră — apasă „Adaugă\".'**
  String get noReminders;

  /// No description provided for @streakWarning.
  ///
  /// In ro, this message translates to:
  /// **'Avertizare streak'**
  String get streakWarning;

  /// No description provided for @streakWarningDesc.
  ///
  /// In ro, this message translates to:
  /// **'Când streak-ul e pe cale să expire (21:30)'**
  String get streakWarningDesc;

  /// No description provided for @testWeb.
  ///
  /// In ro, this message translates to:
  /// **'Pe web notificările nu apar — testează pe telefon.'**
  String get testWeb;

  /// No description provided for @testBlocked.
  ///
  /// In ro, this message translates to:
  /// **'🚫 Permisiunea e blocată — activeaz-o din Settings → Notifications → Stressy.'**
  String get testBlocked;

  /// No description provided for @testComing.
  ///
  /// In ro, this message translates to:
  /// **'🔔 Vine în 10 secunde (poți închide app-ul).'**
  String get testComing;

  /// No description provided for @testNotification.
  ///
  /// In ro, this message translates to:
  /// **'Test notificare'**
  String get testNotification;

  /// No description provided for @remindersPhoneOnly.
  ///
  /// In ro, this message translates to:
  /// **'⚠️ Reminderele funcționează doar pe telefon (Android/iOS), nu pe web.'**
  String get remindersPhoneOnly;

  /// No description provided for @backupCaps.
  ///
  /// In ro, this message translates to:
  /// **'BACKUP DATE'**
  String get backupCaps;

  /// No description provided for @backupInfo.
  ///
  /// In ro, this message translates to:
  /// **'Salvează un backup înainte să ștergi/reinstalezi aplicația. Datele nu se sincronizează automat.'**
  String get backupInfo;

  /// No description provided for @exportData.
  ///
  /// In ro, this message translates to:
  /// **'Exportă datele'**
  String get exportData;

  /// No description provided for @importData.
  ///
  /// In ro, this message translates to:
  /// **'Importă datele'**
  String get importData;

  /// No description provided for @backupCopied.
  ///
  /// In ro, this message translates to:
  /// **'Backup copiat ✅'**
  String get backupCopied;

  /// No description provided for @backupCopiedInfo.
  ///
  /// In ro, this message translates to:
  /// **'Am copiat backup-ul în clipboard. Lipește-l undeva sigur (Notițe, email, mesaj către tine). Ca să restaurezi, apeși „Importă datele\" și lipești textul.'**
  String get backupCopiedInfo;

  /// No description provided for @importBackup.
  ///
  /// In ro, this message translates to:
  /// **'Importă backup'**
  String get importBackup;

  /// No description provided for @importWarning.
  ///
  /// In ro, this message translates to:
  /// **'Lipește aici backup-ul salvat. ⚠️ Va înlocui datele actuale.'**
  String get importWarning;

  /// No description provided for @pasteBackup.
  ///
  /// In ro, this message translates to:
  /// **'Lipește backup-ul...'**
  String get pasteBackup;

  /// No description provided for @import.
  ///
  /// In ro, this message translates to:
  /// **'Importă'**
  String get import;

  /// No description provided for @importOk.
  ///
  /// In ro, this message translates to:
  /// **'Datele au fost restaurate! 🎉'**
  String get importOk;

  /// No description provided for @importFailed.
  ///
  /// In ro, this message translates to:
  /// **'Backup invalid — verifică textul.'**
  String get importFailed;

  /// No description provided for @statsTitle.
  ///
  /// In ro, this message translates to:
  /// **'Statistici'**
  String get statsTitle;

  /// No description provided for @overallCaps.
  ///
  /// In ro, this message translates to:
  /// **'PERFORMANȚĂ GENERALĂ'**
  String get overallCaps;

  /// No description provided for @totalFocusCaps.
  ///
  /// In ro, this message translates to:
  /// **'TIMP TOTAL DE FOCUS'**
  String get totalFocusCaps;

  /// No description provided for @activeDaysCaps.
  ///
  /// In ro, this message translates to:
  /// **'ZILE ACTIVE'**
  String get activeDaysCaps;

  /// No description provided for @bestDayCaps.
  ///
  /// In ro, this message translates to:
  /// **'CEA MAI BUNĂ ZI'**
  String get bestDayCaps;

  /// No description provided for @studyMore.
  ///
  /// In ro, this message translates to:
  /// **'Ai nevoie să înveți mai mult la'**
  String get studyMore;

  /// No description provided for @passAll.
  ///
  /// In ro, this message translates to:
  /// **'Perfect! Le-ai trecut pe toate. 🏆'**
  String get passAll;

  /// No description provided for @passGood.
  ///
  /// In ro, this message translates to:
  /// **'Bravo! Te descurci bine. 💪'**
  String get passGood;

  /// No description provided for @passLow.
  ///
  /// In ro, this message translates to:
  /// **'Nu renunța — urmează mai bine. 💜'**
  String get passLow;

  /// No description provided for @passRateCaps.
  ///
  /// In ro, this message translates to:
  /// **'PROMOVABILITATE'**
  String get passRateCaps;

  /// No description provided for @passedOf.
  ///
  /// In ro, this message translates to:
  /// **'{total, plural, one{{passed} din 1 materie} few{{passed} din {total} materii} other{{passed} din {total} de materii}}'**
  String passedOf(int passed, int total);

  /// No description provided for @resultLabel.
  ///
  /// In ro, this message translates to:
  /// **'rezultat'**
  String get resultLabel;

  /// No description provided for @congrats.
  ///
  /// In ro, this message translates to:
  /// **'Felicitări! 🎉'**
  String get congrats;

  /// No description provided for @itsOk.
  ///
  /// In ro, this message translates to:
  /// **'O să fie bine!'**
  String get itsOk;

  /// No description provided for @examPassed.
  ///
  /// In ro, this message translates to:
  /// **'Ai trecut examenul! Munca ta a dat roade. 🌟'**
  String get examPassed;

  /// No description provided for @examFailed.
  ///
  /// In ro, this message translates to:
  /// **'Nu-i nimic — data viitoare reușești. Fiecare încercare te face mai bun. 💜'**
  String get examFailed;

  /// No description provided for @thanks.
  ///
  /// In ro, this message translates to:
  /// **'Mulțumesc! 🎊'**
  String get thanks;

  /// No description provided for @moveOn.
  ///
  /// In ro, this message translates to:
  /// **'Merg mai departe'**
  String get moveOn;

  /// No description provided for @channelName.
  ///
  /// In ro, this message translates to:
  /// **'Remindere de studiu'**
  String get channelName;

  /// No description provided for @channelDesc.
  ///
  /// In ro, this message translates to:
  /// **'Notificări care îți amintesc să înveți'**
  String get channelDesc;

  /// No description provided for @dailyTitle.
  ///
  /// In ro, this message translates to:
  /// **'Timpul de studiu! 📚'**
  String get dailyTitle;

  /// No description provided for @dailyBody.
  ///
  /// In ro, this message translates to:
  /// **'Hai să bifezi obiectivul de azi ({minutes} min).'**
  String dailyBody(int minutes);

  /// No description provided for @streakTitle.
  ///
  /// In ro, this message translates to:
  /// **'Atenție la streak! 🔥'**
  String get streakTitle;

  /// No description provided for @streakBody.
  ///
  /// In ro, this message translates to:
  /// **'{n, plural, one{Ai un streak de 1 zi. Nu-l rupe acum!} few{Ai un streak de {n} zile. Nu-l rupe acum!} other{Ai un streak de {n} de zile. Nu-l rupe acum!}}'**
  String streakBody(int n);

  /// No description provided for @examReminderTitle.
  ///
  /// In ro, this message translates to:
  /// **'Studiază pentru {exam} 📖'**
  String examReminderTitle(String exam);

  /// No description provided for @examToday.
  ///
  /// In ro, this message translates to:
  /// **'Azi e examenul! Mult succes! 🍀'**
  String get examToday;

  /// No description provided for @examDaysLeft.
  ///
  /// In ro, this message translates to:
  /// **'{n, plural, one{Mai e 1 zi până la examen.} few{Mai sunt {n} zile până la examen.} other{Mai sunt {n} de zile până la examen.}}'**
  String examDaysLeft(int n);

  /// No description provided for @testNowTitle.
  ///
  /// In ro, this message translates to:
  /// **'Test reminder 🔔'**
  String get testNowTitle;

  /// No description provided for @testNowBody.
  ///
  /// In ro, this message translates to:
  /// **'Așa vor arăta reminderele.'**
  String get testNowBody;

  /// No description provided for @testLaterBody.
  ///
  /// In ro, this message translates to:
  /// **'Notificările funcționează! Hai la învățat 📚'**
  String get testLaterBody;

  /// No description provided for @icsExamDesc.
  ///
  /// In ro, this message translates to:
  /// **'Examen ({format}) — mult succes!'**
  String icsExamDesc(String format);

  /// No description provided for @icsStudy.
  ///
  /// In ro, this message translates to:
  /// **'Studiază: {subject}'**
  String icsStudy(String subject);

  /// No description provided for @icsSessionFor.
  ///
  /// In ro, this message translates to:
  /// **'Sesiune pentru {exam}.'**
  String icsSessionFor(String exam);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ro'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ro':
      return AppLocalizationsRo();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
