import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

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
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// No description provided for @quoteOfTheDay.
  ///
  /// In en, this message translates to:
  /// **'Quote of the day'**
  String get quoteOfTheDay;

  /// No description provided for @quoteLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading the quote of the day...'**
  String get quoteLoading;

  /// No description provided for @quoteError.
  ///
  /// In en, this message translates to:
  /// **'Could not load the quote. Tap to retry.'**
  String get quoteError;

  /// No description provided for @hubToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get hubToday;

  /// No description provided for @hubClosestHomework.
  ///
  /// In en, this message translates to:
  /// **'Closest homework'**
  String get hubClosestHomework;

  /// No description provided for @hubAllCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'All caught up!'**
  String get hubAllCaughtUp;

  /// No description provided for @hubNoUnfinishedHomework.
  ///
  /// In en, this message translates to:
  /// **'No unfinished homework.'**
  String get hubNoUnfinishedHomework;

  /// No description provided for @hubOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get hubOpen;

  /// No description provided for @hubYourStats.
  ///
  /// In en, this message translates to:
  /// **'Your stats'**
  String get hubYourStats;

  /// No description provided for @hubStartFocus.
  ///
  /// In en, this message translates to:
  /// **'Start focus'**
  String get hubStartFocus;

  /// No description provided for @hubLast7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get hubLast7Days;

  /// No description provided for @hubDueToday.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get hubDueToday;

  /// No description provided for @hubDueTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Due tomorrow'**
  String get hubDueTomorrow;

  /// No description provided for @hubDueOnDay.
  ///
  /// In en, this message translates to:
  /// **'Due {day}'**
  String hubDueOnDay(String day);

  /// No description provided for @hubDaysLate.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day late} other{{count} days late}}'**
  String hubDaysLate(int count);

  /// No description provided for @hubHabits.
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get hubHabits;

  /// No description provided for @hubHabitsToday.
  ///
  /// In en, this message translates to:
  /// **'{done}/{total} today · {best} d best'**
  String hubHabitsToday(int done, int total, int best);

  /// No description provided for @hubTimer.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get hubTimer;

  /// No description provided for @hubTimerSessions.
  ///
  /// In en, this message translates to:
  /// **'{sessions} sessions · {average}m avg'**
  String hubTimerSessions(int sessions, int average);

  /// No description provided for @hubMinutesShort.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m'**
  String hubMinutesShort(int minutes);

  /// No description provided for @hubHoursShort.
  ///
  /// In en, this message translates to:
  /// **'{hours}h'**
  String hubHoursShort(int hours);

  /// No description provided for @hubHoursMinutesShort.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String hubHoursMinutesShort(int hours, int minutes);

  /// No description provided for @hubStudies.
  ///
  /// In en, this message translates to:
  /// **'Studies'**
  String get hubStudies;

  /// No description provided for @hubOnTimeThisWeek.
  ///
  /// In en, this message translates to:
  /// **'{percent}% on time this week'**
  String hubOnTimeThisWeek(int percent);

  /// No description provided for @hubDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get hubDone;

  /// No description provided for @hubToDo.
  ///
  /// In en, this message translates to:
  /// **'To do'**
  String get hubToDo;

  /// No description provided for @hubLate.
  ///
  /// In en, this message translates to:
  /// **'Late'**
  String get hubLate;

  /// No description provided for @hubWeeklyStreak.
  ///
  /// In en, this message translates to:
  /// **'Weekly habit streak'**
  String get hubWeeklyStreak;

  /// No description provided for @hubWeeklyCompletion.
  ///
  /// In en, this message translates to:
  /// **'Weekly completion'**
  String get hubWeeklyCompletion;

  /// No description provided for @hubHabitsCompleted.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} habits completed'**
  String hubHabitsCompleted(int done, int total);

  /// No description provided for @hubPerfectDays.
  ///
  /// In en, this message translates to:
  /// **'{perfect}/{days} perfect days'**
  String hubPerfectDays(int perfect, int days);

  /// No description provided for @dayLetterSun.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get dayLetterSun;

  /// No description provided for @dayLetterMon.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get dayLetterMon;

  /// No description provided for @dayLetterTue.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get dayLetterTue;

  /// No description provided for @dayLetterWed.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get dayLetterWed;

  /// No description provided for @dayLetterThu.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get dayLetterThu;

  /// No description provided for @dayLetterFri.
  ///
  /// In en, this message translates to:
  /// **'F'**
  String get dayLetterFri;

  /// No description provided for @dayLetterSat.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get dayLetterSat;

  /// No description provided for @habitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get habitsTitle;

  /// No description provided for @habitsTagline.
  ///
  /// In en, this message translates to:
  /// **'Small steps. Big buzz.'**
  String get habitsTagline;

  /// No description provided for @habitsYourHabits.
  ///
  /// In en, this message translates to:
  /// **'Your Habits'**
  String get habitsYourHabits;

  /// No description provided for @habitsAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get habitsAdd;

  /// No description provided for @habitsTodayDate.
  ///
  /// In en, this message translates to:
  /// **'Today · {date}'**
  String habitsTodayDate(String date);

  /// No description provided for @habitsTodayDateProgress.
  ///
  /// In en, this message translates to:
  /// **'Today · {date} · {done} of {total} done'**
  String habitsTodayDateProgress(String date, int done, int total);

  /// No description provided for @habitsDateProgress.
  ///
  /// In en, this message translates to:
  /// **'{date} · {done} of {total} done'**
  String habitsDateProgress(String date, int done, int total);

  /// No description provided for @habitsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No habits yet'**
  String get habitsEmptyTitle;

  /// No description provided for @habitsEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Tap Add to start your first habit.'**
  String get habitsEmptyMessage;

  /// No description provided for @habitsNoneThisDayTitle.
  ///
  /// In en, this message translates to:
  /// **'No habits on this day'**
  String get habitsNoneThisDayTitle;

  /// No description provided for @habitsNoneThisDayMessage.
  ///
  /// In en, this message translates to:
  /// **'Your habits start on the day you created them.'**
  String get habitsNoneThisDayMessage;

  /// No description provided for @habitsStreak.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day streak} other{{count} day streak}}'**
  String habitsStreak(int count);

  /// No description provided for @habitsMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get habitsMoreOptions;

  /// No description provided for @habitsEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get habitsEdit;

  /// No description provided for @habitsDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get habitsDelete;

  /// No description provided for @habitsCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get habitsCancel;

  /// No description provided for @habitsDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete “{name}”?'**
  String habitsDeleteTitle(String name);

  /// No description provided for @habitsDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes the habit and all its progress.'**
  String get habitsDeleteMessage;

  /// No description provided for @habitsNewHabit.
  ///
  /// In en, this message translates to:
  /// **'New habit'**
  String get habitsNewHabit;

  /// No description provided for @habitsEditHabit.
  ///
  /// In en, this message translates to:
  /// **'Edit habit'**
  String get habitsEditHabit;

  /// No description provided for @habitsNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Read 15 minutes'**
  String get habitsNameHint;

  /// No description provided for @habitsPickIcon.
  ///
  /// In en, this message translates to:
  /// **'Pick an icon'**
  String get habitsPickIcon;

  /// No description provided for @habitsSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get habitsSaveChanges;

  /// No description provided for @habitsAddHabit.
  ///
  /// In en, this message translates to:
  /// **'Add habit'**
  String get habitsAddHabit;

  /// No description provided for @habitsIconLabel.
  ///
  /// In en, this message translates to:
  /// **'Icon {name}'**
  String habitsIconLabel(String name);

  /// No description provided for @habitsChooseMonth.
  ///
  /// In en, this message translates to:
  /// **'Choose a month'**
  String get habitsChooseMonth;

  /// No description provided for @habitsJumpToMonth.
  ///
  /// In en, this message translates to:
  /// **'Jump to another month'**
  String get habitsJumpToMonth;

  /// No description provided for @habitsPreviousYear.
  ///
  /// In en, this message translates to:
  /// **'Previous year'**
  String get habitsPreviousYear;

  /// No description provided for @habitsNextYear.
  ///
  /// In en, this message translates to:
  /// **'Next year'**
  String get habitsNextYear;

  /// No description provided for @habitsLegendAllDone.
  ///
  /// In en, this message translates to:
  /// **'All done'**
  String get habitsLegendAllDone;

  /// No description provided for @habitsLegendSomeDone.
  ///
  /// In en, this message translates to:
  /// **'Some done'**
  String get habitsLegendSomeDone;

  /// No description provided for @habitsLegendToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get habitsLegendToday;

  /// No description provided for @habitsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your habits.'**
  String get habitsLoadError;

  /// No description provided for @habitsTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get habitsTryAgain;

  /// No description provided for @studiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Studies'**
  String get studiesTitle;

  /// No description provided for @studiesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Homework quests and weekly timetable.'**
  String get studiesSubtitle;

  /// No description provided for @studiesTabHomework.
  ///
  /// In en, this message translates to:
  /// **'Homework'**
  String get studiesTabHomework;

  /// No description provided for @studiesTabTimetable.
  ///
  /// In en, this message translates to:
  /// **'Timetable'**
  String get studiesTabTimetable;

  /// No description provided for @studiesBannerHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to view full weekly timetable'**
  String get studiesBannerHint;

  /// No description provided for @studiesNoClassesToday.
  ///
  /// In en, this message translates to:
  /// **'No classes today'**
  String get studiesNoClassesToday;

  /// No description provided for @studiesNoMoreClassesToday.
  ///
  /// In en, this message translates to:
  /// **'No more classes today'**
  String get studiesNoMoreClassesToday;

  /// No description provided for @studiesNowNext.
  ///
  /// In en, this message translates to:
  /// **'Now: {current} · Next: {next}'**
  String studiesNowNext(String current, String next);

  /// No description provided for @studiesNowNoMore.
  ///
  /// In en, this message translates to:
  /// **'Now: {current} · No more classes'**
  String studiesNowNoMore(String current);

  /// No description provided for @studiesNextClass.
  ///
  /// In en, this message translates to:
  /// **'Next: {subject} ({time})'**
  String studiesNextClass(String subject, String time);

  /// No description provided for @studiesLoadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load your studies.'**
  String get studiesLoadError;

  /// No description provided for @studiesTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get studiesTryAgain;

  /// No description provided for @studiesAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get studiesAdd;

  /// No description provided for @studiesSectionTodo.
  ///
  /// In en, this message translates to:
  /// **'To do'**
  String get studiesSectionTodo;

  /// No description provided for @studiesNothingLeft.
  ///
  /// In en, this message translates to:
  /// **'Nothing left to do. Nice work!'**
  String get studiesNothingLeft;

  /// No description provided for @studiesSectionMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get studiesSectionMissed;

  /// No description provided for @studiesSectionDoneToday.
  ///
  /// In en, this message translates to:
  /// **'Done today'**
  String get studiesSectionDoneToday;

  /// No description provided for @studiesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No homework right now'**
  String get studiesEmptyTitle;

  /// No description provided for @studiesEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Tap Add when you get some.'**
  String get studiesEmptyMessage;

  /// No description provided for @studiesMarkDone.
  ///
  /// In en, this message translates to:
  /// **'Mark {title} as done'**
  String studiesMarkDone(String title);

  /// No description provided for @studiesMarkNotDone.
  ///
  /// In en, this message translates to:
  /// **'Mark {title} as not done'**
  String studiesMarkNotDone(String title);

  /// No description provided for @studiesStartTimer.
  ///
  /// In en, this message translates to:
  /// **'Start a timer'**
  String get studiesStartTimer;

  /// No description provided for @studiesDaysLate.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day late} other{{count} days late}}'**
  String studiesDaysLate(int count);

  /// No description provided for @studiesDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get studiesDone;

  /// No description provided for @studiesDueToday.
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get studiesDueToday;

  /// No description provided for @studiesDueTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Due tomorrow'**
  String get studiesDueTomorrow;

  /// No description provided for @studiesDueOnDay.
  ///
  /// In en, this message translates to:
  /// **'Due {day}'**
  String studiesDueOnDay(String day);

  /// No description provided for @studiesDueOnDate.
  ///
  /// In en, this message translates to:
  /// **'Due {date}'**
  String studiesDueOnDate(String date);

  /// No description provided for @studiesNewHomework.
  ///
  /// In en, this message translates to:
  /// **'New homework'**
  String get studiesNewHomework;

  /// No description provided for @studiesEditHomework.
  ///
  /// In en, this message translates to:
  /// **'Edit homework'**
  String get studiesEditHomework;

  /// No description provided for @studiesHomeworkHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Exercises 4 to 7, page 52'**
  String get studiesHomeworkHint;

  /// No description provided for @studiesSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get studiesSubject;

  /// No description provided for @studiesFillTimetableFirst.
  ///
  /// In en, this message translates to:
  /// **'Fill in your timetable first, and your subjects will appear here.'**
  String get studiesFillTimetableFirst;

  /// No description provided for @studiesDue.
  ///
  /// In en, this message translates to:
  /// **'Due'**
  String get studiesDue;

  /// No description provided for @studiesToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get studiesToday;

  /// No description provided for @studiesTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get studiesTomorrow;

  /// No description provided for @studiesPickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get studiesPickDate;

  /// No description provided for @studiesSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get studiesSaveChanges;

  /// No description provided for @studiesAddHomework.
  ///
  /// In en, this message translates to:
  /// **'Add homework'**
  String get studiesAddHomework;

  /// No description provided for @studiesDeleteHomework.
  ///
  /// In en, this message translates to:
  /// **'Delete homework'**
  String get studiesDeleteHomework;

  /// No description provided for @studiesDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this homework?'**
  String get studiesDeleteTitle;

  /// No description provided for @studiesDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get studiesDeleteMessage;

  /// No description provided for @studiesCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get studiesCancel;

  /// No description provided for @studiesDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get studiesDelete;

  /// No description provided for @studiesWeeklyTimetable.
  ///
  /// In en, this message translates to:
  /// **'Weekly timetable'**
  String get studiesWeeklyTimetable;

  /// No description provided for @studiesTapCell.
  ///
  /// In en, this message translates to:
  /// **'Tap a cell to add or edit a subject.'**
  String get studiesTapCell;

  /// No description provided for @studiesBreak.
  ///
  /// In en, this message translates to:
  /// **'BREAK'**
  String get studiesBreak;

  /// No description provided for @studiesCellEmpty.
  ///
  /// In en, this message translates to:
  /// **'empty'**
  String get studiesCellEmpty;

  /// No description provided for @studiesSubjectHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Mathematics'**
  String get studiesSubjectHint;

  /// No description provided for @studiesYourSubjects.
  ///
  /// In en, this message translates to:
  /// **'Your subjects'**
  String get studiesYourSubjects;

  /// No description provided for @studiesClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get studiesClear;

  /// No description provided for @studiesSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get studiesSave;

  /// No description provided for @studiesUseSubject.
  ///
  /// In en, this message translates to:
  /// **'Use {subject}'**
  String studiesUseSubject(String subject);

  /// No description provided for @timerTitle.
  ///
  /// In en, this message translates to:
  /// **'Focus timer'**
  String get timerTitle;

  /// No description provided for @timerFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get timerFocus;

  /// No description provided for @timerBreak.
  ///
  /// In en, this message translates to:
  /// **'Break'**
  String get timerBreak;

  /// No description provided for @timerSubtitleBreak.
  ///
  /// In en, this message translates to:
  /// **'Take a moment to recharge.'**
  String get timerSubtitleBreak;

  /// No description provided for @timerSubtitleFocus.
  ///
  /// In en, this message translates to:
  /// **'Stay focused and earn your break.'**
  String get timerSubtitleFocus;

  /// No description provided for @timerWorkingOn.
  ///
  /// In en, this message translates to:
  /// **'Working on'**
  String get timerWorkingOn;

  /// No description provided for @timerReadyToFocus.
  ///
  /// In en, this message translates to:
  /// **'Ready to focus'**
  String get timerReadyToFocus;

  /// No description provided for @timerReadyForBreak.
  ///
  /// In en, this message translates to:
  /// **'Ready for a break'**
  String get timerReadyForBreak;

  /// No description provided for @timerPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get timerPaused;

  /// No description provided for @timerSessionComplete.
  ///
  /// In en, this message translates to:
  /// **'Session complete'**
  String get timerSessionComplete;

  /// No description provided for @timerBreakOver.
  ///
  /// In en, this message translates to:
  /// **'Break is over'**
  String get timerBreakOver;

  /// No description provided for @timerTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'Time left {time}. {label}'**
  String timerTimeLeft(String time, String label);

  /// No description provided for @timerStartFocus.
  ///
  /// In en, this message translates to:
  /// **'Start focus'**
  String get timerStartFocus;

  /// No description provided for @timerReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get timerReset;

  /// No description provided for @timerPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get timerPause;

  /// No description provided for @timerResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get timerResume;

  /// No description provided for @timerSessionCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Session complete!'**
  String get timerSessionCompleteTitle;

  /// No description provided for @timerFocusedFor.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You focused for 1 minute.} other{You focused for {count} minutes.}}'**
  String timerFocusedFor(int count);

  /// No description provided for @timerReadyAnotherRound.
  ///
  /// In en, this message translates to:
  /// **'Ready for another round?'**
  String get timerReadyAnotherRound;

  /// No description provided for @timerMarkHomeworkDone.
  ///
  /// In en, this message translates to:
  /// **'Mark homework as done'**
  String get timerMarkHomeworkDone;

  /// No description provided for @timerStartBreak.
  ///
  /// In en, this message translates to:
  /// **'Start a {minutes} min break'**
  String timerStartBreak(int minutes);

  /// No description provided for @timerStartAnother.
  ///
  /// In en, this message translates to:
  /// **'Start another session'**
  String get timerStartAnother;

  /// No description provided for @timerFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get timerFinish;

  /// No description provided for @timerMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String timerMinutes(int minutes);

  /// No description provided for @timerHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String timerHours(int hours);

  /// No description provided for @timerHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String timerHoursMinutes(int hours, int minutes);

  /// No description provided for @timerCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get timerCustom;

  /// No description provided for @timerCustomDuration.
  ///
  /// In en, this message translates to:
  /// **'Custom duration'**
  String get timerCustomDuration;

  /// No description provided for @timerSetDuration.
  ///
  /// In en, this message translates to:
  /// **'Set duration'**
  String get timerSetDuration;

  /// No description provided for @timerStopTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop the timer?'**
  String get timerStopTitle;

  /// No description provided for @timerStopMessage.
  ///
  /// In en, this message translates to:
  /// **'Your session is not finished yet. If you leave now, it will not be saved.'**
  String get timerStopMessage;

  /// No description provided for @timerKeepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get timerKeepGoing;

  /// No description provided for @timerLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get timerLeave;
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
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
