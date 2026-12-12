// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get language => 'اللغة';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية';

  @override
  String get quoteOfTheDay => 'اقتباس اليوم';

  @override
  String get quoteLoading => 'جارٍ تحميل اقتباس اليوم...';

  @override
  String get quoteError => 'تعذر تحميل الاقتباس. اضغط للمحاولة مرة أخرى.';

  @override
  String get hubToday => 'اليوم';

  @override
  String get hubClosestHomework => 'أقرب واجب';

  @override
  String get hubAllCaughtUp => 'أنجزت كل شيء!';

  @override
  String get hubNoUnfinishedHomework => 'لا توجد واجبات غير منجزة.';

  @override
  String get hubOpen => 'فتح';

  @override
  String get hubYourStats => 'إحصائياتك';

  @override
  String get hubStartFocus => 'ابدأ التركيز';

  @override
  String get hubLast7Days => 'آخر 7 أيام';

  @override
  String get hubDueToday => 'موعده اليوم';

  @override
  String get hubDueTomorrow => 'موعده غدًا';

  @override
  String hubDueOnDay(String day) {
    return 'موعده $day';
  }

  @override
  String hubDaysLate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'متأخر $count يوم',
      many: 'متأخر $count يومًا',
      few: 'متأخر $count أيام',
      two: 'متأخر يومان',
      one: 'متأخر يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get hubHabits => 'العادات';

  @override
  String hubHabitsToday(int done, int total, int best) {
    return '$done/$total اليوم · أفضل سلسلة $best يوم';
  }

  @override
  String get hubTimer => 'المؤقت';

  @override
  String hubTimerSessions(int sessions, int average) {
    return '$sessions جلسات · المتوسط $average د';
  }

  @override
  String hubMinutesShort(int minutes) {
    return '$minutes د';
  }

  @override
  String hubHoursShort(int hours) {
    return '$hours س';
  }

  @override
  String hubHoursMinutesShort(int hours, int minutes) {
    return '$hours س $minutes د';
  }

  @override
  String get hubStudies => 'الدراسة';

  @override
  String hubOnTimeThisWeek(int percent) {
    return '$percent% في الموعد هذا الأسبوع';
  }

  @override
  String get hubDone => 'منجز';

  @override
  String get hubToDo => 'للإنجاز';

  @override
  String get hubLate => 'متأخر';

  @override
  String get hubWeeklyStreak => 'سلسلة العادات الأسبوعية';

  @override
  String get hubWeeklyCompletion => 'الإنجاز الأسبوعي';

  @override
  String hubHabitsCompleted(int done, int total) {
    return 'أُنجزت $done من $total عادات';
  }

  @override
  String hubPerfectDays(int perfect, int days) {
    return '$perfect/$days أيام مثالية';
  }

  @override
  String get dayLetterSun => 'ح';

  @override
  String get dayLetterMon => 'ن';

  @override
  String get dayLetterTue => 'ث';

  @override
  String get dayLetterWed => 'ر';

  @override
  String get dayLetterThu => 'خ';

  @override
  String get dayLetterFri => 'ج';

  @override
  String get dayLetterSat => 'س';

  @override
  String get habitsTitle => 'العادات';

  @override
  String get habitsTagline => 'خطوات صغيرة. حماس كبير.';

  @override
  String get habitsYourHabits => 'عاداتك';

  @override
  String get habitsAdd => 'إضافة';

  @override
  String habitsTodayDate(String date) {
    return 'اليوم · $date';
  }

  @override
  String habitsTodayDateProgress(String date, int done, int total) {
    return 'اليوم · $date · أُنجزت $done من $total';
  }

  @override
  String habitsDateProgress(String date, int done, int total) {
    return '$date · أُنجزت $done من $total';
  }

  @override
  String get habitsEmptyTitle => 'لا توجد عادات بعد';

  @override
  String get habitsEmptyMessage => 'اضغط على إضافة لبدء أول عادة.';

  @override
  String get habitsNoneThisDayTitle => 'لا توجد عادات في هذا اليوم';

  @override
  String get habitsNoneThisDayMessage =>
      'تبدأ عاداتك من اليوم الذي أنشأتها فيه.';

  @override
  String habitsStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سلسلة $count يوم',
      many: 'سلسلة $count يومًا',
      few: 'سلسلة $count أيام',
      two: 'سلسلة يومين',
      one: 'سلسلة يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get habitsMoreOptions => 'خيارات أخرى';

  @override
  String get habitsEdit => 'تعديل';

  @override
  String get habitsDelete => 'حذف';

  @override
  String get habitsCancel => 'إلغاء';

  @override
  String habitsDeleteTitle(String name) {
    return 'حذف «$name»؟';
  }

  @override
  String get habitsDeleteMessage =>
      'سيؤدي هذا إلى حذف العادة وكل تقدمها نهائيًا.';

  @override
  String get habitsNewHabit => 'عادة جديدة';

  @override
  String get habitsEditHabit => 'تعديل العادة';

  @override
  String get habitsNameHint => 'مثال: اقرأ 15 دقيقة';

  @override
  String get habitsPickIcon => 'اختر أيقونة';

  @override
  String get habitsSaveChanges => 'حفظ التغييرات';

  @override
  String get habitsAddHabit => 'إضافة العادة';

  @override
  String habitsIconLabel(String name) {
    return 'أيقونة $name';
  }

  @override
  String get habitsChooseMonth => 'اختر شهرًا';

  @override
  String get habitsJumpToMonth => 'انتقل إلى شهر آخر';

  @override
  String get habitsPreviousYear => 'السنة السابقة';

  @override
  String get habitsNextYear => 'السنة التالية';

  @override
  String get habitsLegendAllDone => 'الكل منجز';

  @override
  String get habitsLegendSomeDone => 'بعضها منجز';

  @override
  String get habitsLegendToday => 'اليوم';

  @override
  String get habitsLoadError => 'تعذر تحميل عاداتك.';

  @override
  String get habitsTryAgain => 'حاول مرة أخرى';

  @override
  String get studiesTitle => 'الدراسة';

  @override
  String get studiesSubtitle => 'مهام الواجبات والجدول الأسبوعي.';

  @override
  String get studiesTabHomework => 'الواجبات';

  @override
  String get studiesTabTimetable => 'الجدول';

  @override
  String get studiesBannerHint => 'اضغط لعرض الجدول الأسبوعي كاملًا';

  @override
  String get studiesNoClassesToday => 'لا حصص اليوم';

  @override
  String get studiesNoMoreClassesToday => 'لا حصص أخرى اليوم';

  @override
  String studiesNowNext(String current, String next) {
    return 'الآن: $current · التالية: $next';
  }

  @override
  String studiesNowNoMore(String current) {
    return 'الآن: $current · لا حصص أخرى';
  }

  @override
  String studiesNextClass(String subject, String time) {
    return 'التالية: $subject ($time)';
  }

  @override
  String get studiesLoadError => 'تعذر تحميل دراستك.';

  @override
  String get studiesTryAgain => 'حاول مرة أخرى';

  @override
  String get studiesAdd => 'إضافة';

  @override
  String get studiesSectionTodo => 'للإنجاز';

  @override
  String get studiesNothingLeft => 'لا شيء متبقٍ. أحسنت!';

  @override
  String get studiesSectionMissed => 'فائتة';

  @override
  String get studiesSectionDoneToday => 'أُنجزت اليوم';

  @override
  String get studiesEmptyTitle => 'لا توجد واجبات حاليًا';

  @override
  String get studiesEmptyMessage => 'اضغط على إضافة عندما يصلك واجب.';

  @override
  String studiesMarkDone(String title) {
    return 'تعليم «$title» كمنجز';
  }

  @override
  String studiesMarkNotDone(String title) {
    return 'تعليم «$title» كغير منجز';
  }

  @override
  String get studiesStartTimer => 'ابدأ مؤقتًا';

  @override
  String studiesDaysLate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'متأخر $count يوم',
      many: 'متأخر $count يومًا',
      few: 'متأخر $count أيام',
      two: 'متأخر يومان',
      one: 'متأخر يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String get studiesDone => 'منجز';

  @override
  String get studiesDueToday => 'موعده اليوم';

  @override
  String get studiesDueTomorrow => 'موعده غدًا';

  @override
  String studiesDueOnDay(String day) {
    return 'موعده $day';
  }

  @override
  String studiesDueOnDate(String date) {
    return 'موعده $date';
  }

  @override
  String get studiesNewHomework => 'واجب جديد';

  @override
  String get studiesEditHomework => 'تعديل الواجب';

  @override
  String get studiesHomeworkHint => 'مثال: التمارين من 4 إلى 7، الصفحة 52';

  @override
  String get studiesSubject => 'المادة';

  @override
  String get studiesFillTimetableFirst => 'املأ جدولك أولًا وستظهر موادك هنا.';

  @override
  String get studiesDue => 'موعد التسليم';

  @override
  String get studiesToday => 'اليوم';

  @override
  String get studiesTomorrow => 'غدًا';

  @override
  String get studiesPickDate => 'اختر تاريخًا';

  @override
  String get studiesSaveChanges => 'حفظ التغييرات';

  @override
  String get studiesAddHomework => 'إضافة الواجب';

  @override
  String get studiesDeleteHomework => 'حذف الواجب';

  @override
  String get studiesDeleteTitle => 'حذف هذا الواجب؟';

  @override
  String get studiesDeleteMessage => 'لا يمكن التراجع عن هذا.';

  @override
  String get studiesCancel => 'إلغاء';

  @override
  String get studiesDelete => 'حذف';

  @override
  String get studiesWeeklyTimetable => 'الجدول الأسبوعي';

  @override
  String get studiesTapCell => 'اضغط على خانة لإضافة مادة أو تعديلها.';

  @override
  String get studiesBreak => 'استراحة';

  @override
  String get studiesCellEmpty => 'فارغة';

  @override
  String get studiesSubjectHint => 'مثال: الرياضيات';

  @override
  String get studiesYourSubjects => 'موادك';

  @override
  String get studiesClear => 'مسح';

  @override
  String get studiesSave => 'حفظ';

  @override
  String studiesUseSubject(String subject) {
    return 'استخدم $subject';
  }

  @override
  String get timerTitle => 'مؤقت التركيز';

  @override
  String get timerFocus => 'تركيز';

  @override
  String get timerBreak => 'استراحة';

  @override
  String get timerSubtitleBreak => 'خذ لحظة لتستعيد نشاطك.';

  @override
  String get timerSubtitleFocus => 'ابقَ مركّزًا واستحق استراحتك.';

  @override
  String get timerWorkingOn => 'أعمل على';

  @override
  String get timerReadyToFocus => 'جاهز للتركيز';

  @override
  String get timerReadyForBreak => 'جاهز للاستراحة';

  @override
  String get timerPaused => 'متوقف مؤقتًا';

  @override
  String get timerSessionComplete => 'اكتملت الجلسة';

  @override
  String get timerBreakOver => 'انتهت الاستراحة';

  @override
  String timerTimeLeft(String time, String label) {
    return 'الوقت المتبقي $time. $label';
  }

  @override
  String get timerStartFocus => 'ابدأ التركيز';

  @override
  String get timerReset => 'إعادة ضبط';

  @override
  String get timerPause => 'إيقاف مؤقت';

  @override
  String get timerResume => 'استئناف';

  @override
  String get timerSessionCompleteTitle => 'اكتملت الجلسة!';

  @override
  String timerFocusedFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ركّزت لمدة $count دقيقة.',
      many: 'ركّزت لمدة $count دقيقة.',
      few: 'ركّزت لمدة $count دقائق.',
      two: 'ركّزت لمدة دقيقتين.',
      one: 'ركّزت لمدة دقيقة واحدة.',
    );
    return '$_temp0';
  }

  @override
  String get timerReadyAnotherRound => 'هل أنت مستعد لجولة أخرى؟';

  @override
  String get timerMarkHomeworkDone => 'تعليم الواجب كمنجز';

  @override
  String timerStartBreak(int minutes) {
    return 'ابدأ استراحة $minutes د';
  }

  @override
  String get timerStartAnother => 'ابدأ جلسة أخرى';

  @override
  String get timerFinish => 'إنهاء';

  @override
  String timerMinutes(int minutes) {
    return '$minutes د';
  }

  @override
  String timerHours(int hours) {
    return '$hours س';
  }

  @override
  String timerHoursMinutes(int hours, int minutes) {
    return '$hours س $minutes د';
  }

  @override
  String get timerCustom => 'مخصص';

  @override
  String get timerCustomDuration => 'مدة مخصصة';

  @override
  String get timerSetDuration => 'تعيين المدة';

  @override
  String get timerStopTitle => 'إيقاف المؤقت؟';

  @override
  String get timerStopMessage =>
      'لم تنتهِ جلستك بعد. إذا غادرت الآن فلن يتم حفظها.';

  @override
  String get timerKeepGoing => 'واصل';

  @override
  String get timerLeave => 'مغادرة';
}
