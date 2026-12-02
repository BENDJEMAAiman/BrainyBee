

import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/model/timetable_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/studies_design.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/subject_color.dart';

const double _timeColumnWidth = 42;
const double _cellHeight = 52;

class TimetableTable extends StatelessWidget {
  const TimetableTable({
    super.key,
    required this.timetable,
    required this.now,
    required this.onCellTap,
  });

  final Timetable timetable;
  final DateTime now;
  final void Function(int day, int slot) onCellTap;

  @override
  Widget build(BuildContext context) {
    final todayDay = TimetableLayout.dayIndexFor(now);
    final currentSlot = TimetableLayout.slotIndexFor(now);

    final rows = <Widget>[];

    for (var slot = 0; slot < TimetableLayout.slotCount; slot++) {
      rows.add(
        Row(
          children: [
            SizedBox(
              width: _timeColumnWidth,
              child: Center(
                child: Text(
                  TimetableLayout.slotLabel(slot),
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: StudiesDesign.secondary,
                  ),
                ),
              ),
            ),
            for (var day = 0; day < TimetableLayout.dayCount; day++)
              Expanded(
                child: _TimetableCell(
                  subject: timetable.subjectAt(day, slot),
                  isNow: day == todayDay && slot == currentSlot,
                  semanticsLabel:
                      '${TimetableLayout.dayNames[day]} '
                      '${TimetableLayout.slotLabel(slot)}',
                  onTap: () => onCellTap(day, slot),
                ),
              ),
          ],
        ),
      );

      if (slot == TimetableLayout.breakAfterSlot) {
        rows.add(const _BreakRow());
      }
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(8, 14, 8, 10),
      decoration: BoxDecoration(
        color: StudiesDesign.card,
        borderRadius: BorderRadius.circular(StudiesDesign.radius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              'Weekly timetable',
              style: StudiesDesign.cardTitle,
            ),
          ),
          const SizedBox(height: 4),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              'Tap a cell to add or edit a subject.',
              style: TextStyle(
                fontSize: 11,
                color: StudiesDesign.secondary,
              ),
            ),
          ),
          const SizedBox(height: 12),

          Row(
            children: [
              const SizedBox(width: _timeColumnWidth),
              for (var day = 0; day < TimetableLayout.dayCount; day++)
                Expanded(
                  child: _DayHeader(
                    label: TimetableLayout.dayShortNames[day],
                    isToday: day == todayDay,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 3),
          ...rows,
        ],
      ),
    );
  }
}

class _DayHeader extends StatelessWidget {
  const _DayHeader({
    required this.label,
    required this.isToday,
  });

  final String label;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(2),
      child: Container(
        height: 29,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isToday ? StudiesDesign.yellow : Colors.transparent,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            color: StudiesDesign.text,
          ),
        ),
      ),
    );
  }
}

class _BreakRow extends StatelessWidget {
  const _BreakRow();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          SizedBox(
            width: _timeColumnWidth,
            child: Center(
              child: Text(
                TimetableLayout.breakLabel,
                style: const TextStyle(
                  fontSize: 9,
                  color: StudiesDesign.secondary,
                ),
              ),
            ),
          ),
          const Expanded(
            child: Center(
              child: Text(
                'BREAK',
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                  color: StudiesDesign.secondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TimetableCell extends StatelessWidget {
  const _TimetableCell({
    required this.subject,
    required this.isNow,
    required this.semanticsLabel,
    required this.onTap,
  });

  final String subject;
  final bool isNow;
  final String semanticsLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hasSubject = subject.isNotEmpty;

    return Padding(
      padding: const EdgeInsets.all(2),
      child: Semantics(
        button: true,
        label: '$semanticsLabel: ${hasSubject ? subject : 'empty'}',
        excludeSemantics: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            height: _cellHeight,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: hasSubject
                  ? SubjectColors.of(subject)
                  : const Color(0xFFF7F7F7),
              borderRadius: BorderRadius.circular(9),
              border: Border.all(
                color: isNow ? StudiesDesign.blue : Colors.transparent,
                width: 2,
              ),
            ),
            child: hasSubject
                ? Text(
                    subject,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: StudiesDesign.text,
                    ),
                  )
                : const Icon(
                    Icons.add_rounded,
                    size: 15,
                    color: StudiesDesign.secondary,
                  ),
          ),
        ),
      ),
    );
  }
}