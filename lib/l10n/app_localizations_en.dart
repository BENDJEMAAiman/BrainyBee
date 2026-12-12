// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية';

  @override
  String get quoteOfTheDay => 'Quote of the day';

  @override
  String get quoteLoading => 'Loading the quote of the day...';

  @override
  String get quoteError => 'Could not load the quote. Tap to retry.';

  @override
  String get hubToday => 'Today';

  @override
  String get hubClosestHomework => 'Closest homework';

  @override
  String get hubAllCaughtUp => 'All caught up!';

  @override
  String get hubNoUnfinishedHomework => 'No unfinished homework.';

  @override
  String get hubOpen => 'Open';

  @override
  String get hubYourStats => 'Your stats';

  @override
  String get hubStartFocus => 'Start focus';

  @override
  String get hubLast7Days => 'Last 7 days';

  @override
  String get hubDueToday => 'Due today';

  @override
  String get hubDueTomorrow => 'Due tomorrow';

  @override
  String hubDueOnDay(String day) {
    return 'Due $day';
  }

  @override
  String hubDaysLate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days late',
      one: '1 day late',
    );
    return '$_temp0';
  }

  @override
  String get hubHabits => 'Habits';

  @override
  String hubHabitsToday(int done, int total, int best) {
    return '$done/$total today · $best d best';
  }

  @override
  String get hubTimer => 'Timer';

  @override
  String hubTimerSessions(int sessions, int average) {
    return '$sessions sessions · ${average}m avg';
  }

  @override
  String hubMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String hubHoursShort(int hours) {
    return '${hours}h';
  }

  @override
  String hubHoursMinutesShort(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get hubStudies => 'Studies';

  @override
  String hubOnTimeThisWeek(int percent) {
    return '$percent% on time this week';
  }

  @override
  String get hubDone => 'Done';

  @override
  String get hubToDo => 'To do';

  @override
  String get hubLate => 'Late';

  @override
  String get hubWeeklyStreak => 'Weekly habit streak';

  @override
  String get hubWeeklyCompletion => 'Weekly completion';

  @override
  String hubHabitsCompleted(int done, int total) {
    return '$done of $total habits completed';
  }

  @override
  String hubPerfectDays(int perfect, int days) {
    return '$perfect/$days perfect days';
  }

  @override
  String get dayLetterSun => 'S';

  @override
  String get dayLetterMon => 'M';

  @override
  String get dayLetterTue => 'T';

  @override
  String get dayLetterWed => 'W';

  @override
  String get dayLetterThu => 'T';

  @override
  String get dayLetterFri => 'F';

  @override
  String get dayLetterSat => 'S';

  @override
  String get habitsTitle => 'Habits';

  @override
  String get habitsTagline => 'Small steps. Big buzz.';

  @override
  String get habitsYourHabits => 'Your Habits';

  @override
  String get habitsAdd => 'Add';

  @override
  String habitsTodayDate(String date) {
    return 'Today · $date';
  }

  @override
  String habitsTodayDateProgress(String date, int done, int total) {
    return 'Today · $date · $done of $total done';
  }

  @override
  String habitsDateProgress(String date, int done, int total) {
    return '$date · $done of $total done';
  }

  @override
  String get habitsEmptyTitle => 'No habits yet';

  @override
  String get habitsEmptyMessage => 'Tap Add to start your first habit.';

  @override
  String get habitsNoneThisDayTitle => 'No habits on this day';

  @override
  String get habitsNoneThisDayMessage =>
      'Your habits start on the day you created them.';

  @override
  String habitsStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count day streak',
      one: '1 day streak',
    );
    return '$_temp0';
  }

  @override
  String get habitsMoreOptions => 'More options';

  @override
  String get habitsEdit => 'Edit';

  @override
  String get habitsDelete => 'Delete';

  @override
  String get habitsCancel => 'Cancel';

  @override
  String habitsDeleteTitle(String name) {
    return 'Delete “$name”?';
  }

  @override
  String get habitsDeleteMessage =>
      'This permanently deletes the habit and all its progress.';

  @override
  String get habitsNewHabit => 'New habit';

  @override
  String get habitsEditHabit => 'Edit habit';

  @override
  String get habitsNameHint => 'e.g. Read 15 minutes';

  @override
  String get habitsPickIcon => 'Pick an icon';

  @override
  String get habitsSaveChanges => 'Save changes';

  @override
  String get habitsAddHabit => 'Add habit';

  @override
  String habitsIconLabel(String name) {
    return 'Icon $name';
  }

  @override
  String get habitsChooseMonth => 'Choose a month';

  @override
  String get habitsJumpToMonth => 'Jump to another month';

  @override
  String get habitsPreviousYear => 'Previous year';

  @override
  String get habitsNextYear => 'Next year';

  @override
  String get habitsLegendAllDone => 'All done';

  @override
  String get habitsLegendSomeDone => 'Some done';

  @override
  String get habitsLegendToday => 'Today';

  @override
  String get habitsLoadError => 'Could not load your habits.';

  @override
  String get habitsTryAgain => 'Try again';

  @override
  String get studiesTitle => 'Studies';

  @override
  String get studiesSubtitle => 'Homework quests and weekly timetable.';

  @override
  String get studiesTabHomework => 'Homework';

  @override
  String get studiesTabTimetable => 'Timetable';

  @override
  String get studiesBannerHint => 'Tap to view full weekly timetable';

  @override
  String get studiesNoClassesToday => 'No classes today';

  @override
  String get studiesNoMoreClassesToday => 'No more classes today';

  @override
  String studiesNowNext(String current, String next) {
    return 'Now: $current · Next: $next';
  }

  @override
  String studiesNowNoMore(String current) {
    return 'Now: $current · No more classes';
  }

  @override
  String studiesNextClass(String subject, String time) {
    return 'Next: $subject ($time)';
  }

  @override
  String get studiesLoadError => 'Could not load your studies.';

  @override
  String get studiesTryAgain => 'Try again';

  @override
  String get studiesAdd => 'Add';

  @override
  String get studiesSectionTodo => 'To do';

  @override
  String get studiesNothingLeft => 'Nothing left to do. Nice work!';

  @override
  String get studiesSectionMissed => 'Missed';

  @override
  String get studiesSectionDoneToday => 'Done today';

  @override
  String get studiesEmptyTitle => 'No homework right now';

  @override
  String get studiesEmptyMessage => 'Tap Add when you get some.';

  @override
  String studiesMarkDone(String title) {
    return 'Mark $title as done';
  }

  @override
  String studiesMarkNotDone(String title) {
    return 'Mark $title as not done';
  }

  @override
  String get studiesStartTimer => 'Start a timer';

  @override
  String studiesDaysLate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days late',
      one: '1 day late',
    );
    return '$_temp0';
  }

  @override
  String get studiesDone => 'Done';

  @override
  String get studiesDueToday => 'Due today';

  @override
  String get studiesDueTomorrow => 'Due tomorrow';

  @override
  String studiesDueOnDay(String day) {
    return 'Due $day';
  }

  @override
  String studiesDueOnDate(String date) {
    return 'Due $date';
  }

  @override
  String get studiesNewHomework => 'New homework';

  @override
  String get studiesEditHomework => 'Edit homework';

  @override
  String get studiesHomeworkHint => 'e.g. Exercises 4 to 7, page 52';

  @override
  String get studiesSubject => 'Subject';

  @override
  String get studiesFillTimetableFirst =>
      'Fill in your timetable first, and your subjects will appear here.';

  @override
  String get studiesDue => 'Due';

  @override
  String get studiesToday => 'Today';

  @override
  String get studiesTomorrow => 'Tomorrow';

  @override
  String get studiesPickDate => 'Pick a date';

  @override
  String get studiesSaveChanges => 'Save changes';

  @override
  String get studiesAddHomework => 'Add homework';

  @override
  String get studiesDeleteHomework => 'Delete homework';

  @override
  String get studiesDeleteTitle => 'Delete this homework?';

  @override
  String get studiesDeleteMessage => 'This cannot be undone.';

  @override
  String get studiesCancel => 'Cancel';

  @override
  String get studiesDelete => 'Delete';

  @override
  String get studiesWeeklyTimetable => 'Weekly timetable';

  @override
  String get studiesTapCell => 'Tap a cell to add or edit a subject.';

  @override
  String get studiesBreak => 'BREAK';

  @override
  String get studiesCellEmpty => 'empty';

  @override
  String get studiesSubjectHint => 'e.g. Mathematics';

  @override
  String get studiesYourSubjects => 'Your subjects';

  @override
  String get studiesClear => 'Clear';

  @override
  String get studiesSave => 'Save';

  @override
  String studiesUseSubject(String subject) {
    return 'Use $subject';
  }

  @override
  String get timerTitle => 'Focus timer';

  @override
  String get timerFocus => 'Focus';

  @override
  String get timerBreak => 'Break';

  @override
  String get timerSubtitleBreak => 'Take a moment to recharge.';

  @override
  String get timerSubtitleFocus => 'Stay focused and earn your break.';

  @override
  String get timerWorkingOn => 'Working on';

  @override
  String get timerReadyToFocus => 'Ready to focus';

  @override
  String get timerReadyForBreak => 'Ready for a break';

  @override
  String get timerPaused => 'Paused';

  @override
  String get timerSessionComplete => 'Session complete';

  @override
  String get timerBreakOver => 'Break is over';

  @override
  String timerTimeLeft(String time, String label) {
    return 'Time left $time. $label';
  }

  @override
  String get timerStartFocus => 'Start focus';

  @override
  String get timerReset => 'Reset';

  @override
  String get timerPause => 'Pause';

  @override
  String get timerResume => 'Resume';

  @override
  String get timerSessionCompleteTitle => 'Session complete!';

  @override
  String timerFocusedFor(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You focused for $count minutes.',
      one: 'You focused for 1 minute.',
    );
    return '$_temp0';
  }

  @override
  String get timerReadyAnotherRound => 'Ready for another round?';

  @override
  String get timerMarkHomeworkDone => 'Mark homework as done';

  @override
  String timerStartBreak(int minutes) {
    return 'Start a $minutes min break';
  }

  @override
  String get timerStartAnother => 'Start another session';

  @override
  String get timerFinish => 'Finish';

  @override
  String timerMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String timerHours(int hours) {
    return '$hours h';
  }

  @override
  String timerHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String get timerCustom => 'Custom';

  @override
  String get timerCustomDuration => 'Custom duration';

  @override
  String get timerSetDuration => 'Set duration';

  @override
  String get timerStopTitle => 'Stop the timer?';

  @override
  String get timerStopMessage =>
      'Your session is not finished yet. If you leave now, it will not be saved.';

  @override
  String get timerKeepGoing => 'Keep going';

  @override
  String get timerLeave => 'Leave';
}
