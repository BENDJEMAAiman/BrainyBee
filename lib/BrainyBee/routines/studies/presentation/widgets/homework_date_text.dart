import 'package:intl/intl.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/model/homework_model.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

/// Turns dates into the short texts shown in the homework UI, in the app's
/// language.
class HomeworkDateText {
  HomeworkDateText._();

  /// Name of a school day. [dayIndex]: 0 = Sunday ... 6 = Saturday.
  static String weekdayName(int dayIndex, String localeName) {
    // 1 January 2023 was a Sunday.
    return DateFormat.EEEE(localeName).format(DateTime(2023, 1, 1 + dayIndex));
  }

  /// Short name of a school day (used in the timetable header).
  static String weekdayShort(int dayIndex, String localeName) {
    return DateFormat.E(localeName).format(DateTime(2023, 1, 1 + dayIndex));
  }

  /// A date as text: "Mon, 2 Nov" / "الاثنين، 2 نوفمبر".
  static String short(DateTime date, String localeName) {
    return DateFormat('E, d MMM', localeName).format(date);
  }

  /// The line shown under a homework title, e.g. "Due tomorrow" or
  /// "2 days late".
  static String dueLabel(
    Homework homework,
    DateTime today,
    AppLocalizations l10n,
    String localeName,
  ) {
    switch (homework.statusOn(today)) {
      case HomeworkStatus.missed:
        return l10n.studiesDaysLate(homework.daysLate(today));

      case HomeworkStatus.doneToday:
      case HomeworkStatus.archived:
        return l10n.studiesDone;

      case HomeworkStatus.todo:
        final days = homework.daysUntilDue(today);

        if (days == 0) return l10n.studiesDueToday;
        if (days == 1) return l10n.studiesDueTomorrow;

        if (days < 7) {
          return l10n.studiesDueOnDay(
            DateFormat.EEEE(localeName).format(homework.dueDate),
          );
        }

        return l10n.studiesDueOnDate(
          DateFormat('d MMM', localeName).format(homework.dueDate),
        );
    }
  }
}