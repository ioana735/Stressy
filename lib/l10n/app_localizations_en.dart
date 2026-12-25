// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navDashboard => 'Dashboard';

  @override
  String get navPlan => 'Plan';

  @override
  String get navGrades => 'Grades';

  @override
  String get navStats => 'Stats';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get add => 'Add';

  @override
  String get done => 'Done';

  @override
  String get today => 'Today';

  @override
  String get todayCaps => 'TODAY';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String get yesterday => 'Yesterday';

  @override
  String get past => 'past';

  @override
  String dayCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String inDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'in $n days',
      one: 'in 1 day',
    );
    return '$_temp0';
  }

  @override
  String get exams => 'Exams';

  @override
  String sessionSaved(String duration) {
    return 'Session saved: $duration ✅';
  }

  @override
  String nowStudying(String subject) {
    return 'Now studying: $subject 📚';
  }

  @override
  String studying(String subject) {
    return 'Studying: $subject';
  }

  @override
  String get generalSubject => 'general';

  @override
  String get breakTitle => 'Break time! ☕';

  @override
  String get breakOverTitle => 'Break is over 📚';

  @override
  String get breakBody => 'Take a short rest.';

  @override
  String get breakOverBody => 'Back to work — you\'ve got this!';

  @override
  String get breakSnack => '☕ Break time! Get some rest.';

  @override
  String get breakOverSnack => '📚 Break is over — back to work!';

  @override
  String sessionFinished(String duration) {
    return 'Session finished! 🎉 ($duration)';
  }

  @override
  String get goalReached =>
      'Congratulations! You\'ve reached today\'s goal. 🎉';

  @override
  String goalProgress(int pct) {
    return 'Stay focused. You\'re at $pct% of your daily goal.';
  }

  @override
  String get switchAction => '• Switch';

  @override
  String get streak => 'Streak';

  @override
  String get total => 'Total';

  @override
  String get weeklyProgress => 'Weekly progress';

  @override
  String pctOfGoal(int pct) {
    return '$pct% of goal';
  }

  @override
  String get goalPicker => '🎯 Goal:';

  @override
  String get seeAll => 'See all';

  @override
  String studyPerDay(int hours) {
    return '${hours}h/day of study';
  }

  @override
  String get noPlanWarning => '⚠️ No plan — tap to make one';

  @override
  String get todayTodo => 'Today\'s tasks';

  @override
  String get outsidePlan => 'Outside the plan';

  @override
  String get startStudying => 'START STUDYING';

  @override
  String breakTimer(String time) {
    return 'BREAK • $time';
  }

  @override
  String stopTimer(String time) {
    return 'STOP • $time';
  }

  @override
  String get studySession => 'Study session';

  @override
  String get subjectOptional => 'SUBJECT (optional)';

  @override
  String get sessionSubjectHint => 'e.g. Maths, Programming...';

  @override
  String get fromTodaysPlan => 'From today\'s plan:';

  @override
  String get howStudy => 'HOW DO YOU WANT TO STUDY?';

  @override
  String get timer => 'Timer';

  @override
  String get timerDesc => 'Counts down until your chosen time is up';

  @override
  String get stopwatch => 'Stopwatch';

  @override
  String get stopwatchDesc => 'Counts up — stop whenever you want';

  @override
  String get howMuchStudied => 'HOW LONG DID YOU STUDY?';

  @override
  String get howLong => 'HOW LONG?';

  @override
  String get hours => 'Hours';

  @override
  String get minutes => 'Minutes';

  @override
  String get breaks => 'Breaks';

  @override
  String get workFor => 'Work';

  @override
  String get breakFor => 'Break';

  @override
  String get startSession => 'Start session';

  @override
  String get switchTo => 'Switch to what?';

  @override
  String get todaysTasks => 'Today\'s tasks:';

  @override
  String get now => 'now';

  @override
  String get orTypeSubject => 'Or type a subject:';

  @override
  String get switchSubjectHint => 'e.g. History';

  @override
  String get switchButton => 'Switch';

  @override
  String get planSubtitle => 'Plan ahead what you study and for how long.';

  @override
  String get calendarLegend => '● Each coloured dot = one exam';

  @override
  String get addExam => 'Add exam';

  @override
  String get editExam => 'Edit exam';

  @override
  String get noExams => 'Put your exams on the calendar.';

  @override
  String get noBlocks => 'Nothing planned for this day.';

  @override
  String get calendarDownloaded => 'Calendar downloaded — open it to add it 📅';

  @override
  String get calendarExportFailed =>
      'Couldn\'t export the calendar. Try again.';

  @override
  String get examUpdated => 'Exam updated ✏️';

  @override
  String get examAdded => 'Exam added 📅';

  @override
  String get subjectOrName => 'SUBJECT / NAME';

  @override
  String get examNameHint => 'e.g. Calculus';

  @override
  String get typeCaps => 'TYPE';

  @override
  String get customKindHint => 'Your own (e.g. Presentation, Lab...)';

  @override
  String get formatCaps => 'FORMAT';

  @override
  String get colorCaps => 'COLOUR';

  @override
  String get random => 'Random';

  @override
  String get dateCaps => 'DATE';

  @override
  String get timeCaps => 'TIME';

  @override
  String get makePlan => 'Make me a study plan';

  @override
  String get hoursPerDay => 'Hours per day:';

  @override
  String get startStudyFrom => 'START STUDYING ON';

  @override
  String get dailyTask => 'WHAT TO DO EACH DAY (optional)';

  @override
  String get dailyTaskHint => 'e.g. Ch. 3-5 + exercises';

  @override
  String get showsInGrades => 'SHOWS IN GRADES';

  @override
  String get groupingInfo =>
      'Grouped automatically with other exams that have exactly the same name above.';

  @override
  String get yearCaps => 'YEAR';

  @override
  String get semesterCaps => 'SEMESTER';

  @override
  String get creditsCaps => 'CREDITS';

  @override
  String get weightCaps => 'WEIGHT IN GRADE';

  @override
  String get averageInfo => 'The average is the plain mean of all grades.';

  @override
  String get gradeIfAny => 'Grade (if you have it):';

  @override
  String get gradeExample => 'e.g. 9.50';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get saveExam => 'Save exam';

  @override
  String get deleteExamButton => '🗑️  Delete exam';

  @override
  String get kindExam => 'Exam';

  @override
  String get kindTest => 'Test';

  @override
  String get kindOther => 'Other';

  @override
  String get formatWritten => 'Written';

  @override
  String get formatOral => 'Oral';

  @override
  String get styleSpaced => 'Spaced';

  @override
  String get styleCramming => 'Cramming';

  @override
  String get styleSpacedDesc =>
      'About the same every day — steady, with reviews.';

  @override
  String get styleCrammingDesc =>
      'Less at first, more and more as the exam gets closer.';

  @override
  String get manuallyChecked => 'Checked manually';

  @override
  String get gradesTitle => 'Grades';

  @override
  String get manualGrade => 'Manual grade';

  @override
  String gradesMode(String mode) {
    return 'Mode: $mode · change it in Settings';
  }

  @override
  String get university => 'University';

  @override
  String get highSchool => 'High school';

  @override
  String get gradesLegend =>
      '🔗 = grade from an exam (added in Plan) · add the others here';

  @override
  String get all => 'All';

  @override
  String yearSemester(int year, int semester) {
    return 'Year $year · Sem $semester';
  }

  @override
  String get weightedAverage => 'Weighted average (credits)';

  @override
  String get overallAverage => 'Overall average';

  @override
  String creditCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n credits',
      one: '1 credit',
    );
    return '$_temp0';
  }

  @override
  String get addFirstGrade => 'Add your first subject and grade.';

  @override
  String fromPlan(String details) {
    return '$details · from Plan';
  }

  @override
  String componentCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n components',
      one: '1 component',
    );
    return '$_temp0';
  }

  @override
  String deleteQuestion(String name) {
    return 'Delete “$name”?';
  }

  @override
  String deleteExamGroup(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other:
          'All $n exams for this subject will be permanently removed from Plan and Grades.',
      one:
          'The exam and its grade will be permanently removed from Plan and Grades.',
    );
    return '$_temp0';
  }

  @override
  String get component => 'Component';

  @override
  String get editGrade => 'Edit grade';

  @override
  String get addGradeTitle => 'Add a grade';

  @override
  String get addGradeButton => 'Save grade';

  @override
  String get subjectCaps => 'SUBJECT';

  @override
  String get gradeSubjectHint => 'e.g. Maths';

  @override
  String get subjectRequired => 'Fill in the subject to save the grade.';

  @override
  String get year => 'Year';

  @override
  String get credits => 'Credits';

  @override
  String get subjectGrades => 'Grades for this subject';

  @override
  String get subjectAverageInfo => 'Subject average = the mean of its grades.';

  @override
  String get gradeFromComponents => 'Grade from components (%)';

  @override
  String get gradeColon => 'Grade:';

  @override
  String totalPct(int pct) {
    return 'Total: $pct%';
  }

  @override
  String get name => 'Name';

  @override
  String get grade => 'Grade';

  @override
  String gradesFor(String subject) {
    return 'Grades — $subject';
  }

  @override
  String get examGradesInfo =>
      'Name, grade and percentage — edit them right here.';

  @override
  String get settings => 'Settings';

  @override
  String get settingsSubtitle => 'Manage your goals and daily reminders.';

  @override
  String get appearanceCaps => 'APPEARANCE';

  @override
  String get darkMode => 'Dark mode';

  @override
  String get languageCaps => 'LANGUAGE';

  @override
  String get languageAuto => 'Auto';

  @override
  String get dailyGoalCaps => 'DAILY GOAL';

  @override
  String get goalTip =>
      'A realistic goal helps you stay focused without burning out.';

  @override
  String get gradeModeCaps => 'GRADE MODE';

  @override
  String get remindersCaps => 'REMINDERS';

  @override
  String get reminderTimes => 'Notification times';

  @override
  String get reminderInfo =>
      'You get a notification every day at each chosen time. Add as many as you like.';

  @override
  String get noReminders => 'No times yet — tap “Add”.';

  @override
  String get streakWarning => 'Streak warning';

  @override
  String get streakWarningDesc => 'When your streak is about to expire (21:30)';

  @override
  String get testWeb =>
      'Notifications don\'t show on the web — test on a phone.';

  @override
  String get testBlocked =>
      '🚫 Permission is blocked — turn it on in Settings → Notifications → Stressy.';

  @override
  String get testComing => '🔔 Coming in 10 seconds (you can close the app).';

  @override
  String get testNotification => 'Test notification';

  @override
  String get remindersPhoneOnly =>
      '⚠️ Reminders only work on a phone (Android/iOS), not on the web.';

  @override
  String get backupCaps => 'DATA BACKUP';

  @override
  String get backupInfo =>
      'Save a backup before you delete or reinstall the app. Your data isn\'t synced automatically.';

  @override
  String get exportData => 'Export data';

  @override
  String get importData => 'Import data';

  @override
  String get backupCopied => 'Backup copied ✅';

  @override
  String get backupCopiedInfo =>
      'The backup is on your clipboard. Paste it somewhere safe (Notes, email, a message to yourself). To restore it, tap “Import data” and paste the text.';

  @override
  String get importBackup => 'Import backup';

  @override
  String get importWarning =>
      'Paste your saved backup here. ⚠️ It will replace your current data.';

  @override
  String get pasteBackup => 'Paste the backup...';

  @override
  String get import => 'Import';

  @override
  String get importOk => 'Your data has been restored! 🎉';

  @override
  String get importFailed => 'Invalid backup — check the text.';

  @override
  String get statsTitle => 'Statistics';

  @override
  String get overallCaps => 'OVERALL PERFORMANCE';

  @override
  String get totalFocusCaps => 'TOTAL FOCUS TIME';

  @override
  String get activeDaysCaps => 'ACTIVE DAYS';

  @override
  String get bestDayCaps => 'BEST DAY';

  @override
  String get studyMore => 'You need to study more for';

  @override
  String get passAll => 'Perfect! You passed them all. 🏆';

  @override
  String get passGood => 'Well done! You\'re doing great. 💪';

  @override
  String get passLow => 'Don\'t give up — better days are coming. 💜';

  @override
  String get passRateCaps => 'PASS RATE';

  @override
  String passedOf(int passed, int total) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$passed of $total subjects',
      one: '$passed of 1 subject',
    );
    return '$_temp0';
  }

  @override
  String get resultLabel => 'result';

  @override
  String get congrats => 'Congratulations! 🎉';

  @override
  String get itsOk => 'It will be okay!';

  @override
  String get examPassed => 'You passed the exam! Your work paid off. 🌟';

  @override
  String get examFailed =>
      'That\'s alright — you\'ll make it next time. Every attempt makes you better. 💜';

  @override
  String get thanks => 'Thank you! 🎊';

  @override
  String get moveOn => 'Moving on';

  @override
  String get channelName => 'Study reminders';

  @override
  String get channelDesc => 'Notifications that remind you to study';

  @override
  String get dailyTitle => 'Time to study! 📚';

  @override
  String dailyBody(int minutes) {
    return 'Let\'s hit today\'s goal ($minutes min).';
  }

  @override
  String get streakTitle => 'Watch your streak! 🔥';

  @override
  String streakBody(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'You have a $n-day streak. Don\'t break it now!',
    );
    return '$_temp0';
  }

  @override
  String examReminderTitle(String exam) {
    return 'Study for $exam 📖';
  }

  @override
  String get examToday => 'The exam is today! Good luck! 🍀';

  @override
  String examDaysLeft(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days left until the exam.',
      one: '1 day left until the exam.',
    );
    return '$_temp0';
  }

  @override
  String get testNowTitle => 'Test reminder 🔔';

  @override
  String get testNowBody => 'This is what reminders will look like.';

  @override
  String get testLaterBody => 'Notifications work! Let\'s study 📚';

  @override
  String icsExamDesc(String format) {
    return 'Exam ($format) — good luck!';
  }

  @override
  String icsStudy(String subject) {
    return 'Study: $subject';
  }

  @override
  String icsSessionFor(String exam) {
    return 'Study session for $exam.';
  }
}
