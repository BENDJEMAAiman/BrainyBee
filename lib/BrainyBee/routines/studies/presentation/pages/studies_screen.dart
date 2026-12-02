

import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/model/homework_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/model/timetable_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/homework_form_sheet.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/homework_list.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/studies_design.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/timetable_cell_sheet.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/timetable_table.dart';

enum _StudiesTab { homework, timetable }

class StudiesScreen extends StatefulWidget {
  const StudiesScreen({
    super.key,
    required this.timetable,
    required this.homeworks,
    required this.now,
    required this.onTimetableCellChanged,
    required this.onAddHomework,
    required this.onEditHomework,
    required this.onDeleteHomework,
    required this.onToggleHomework,
    required this.onStartTimer,
  });

  final Timetable timetable;
  final List<Homework> homeworks;
  final DateTime now;

  final void Function(int day, int slot, String subject)
      onTimetableCellChanged;

  final void Function(HomeworkFormData data) onAddHomework;

  final void Function(Homework homework, HomeworkFormData data)
      onEditHomework;

  final void Function(Homework homework) onDeleteHomework;
  final void Function(Homework homework) onToggleHomework;
  final void Function(Homework homework) onStartTimer;

  @override
  State<StudiesScreen> createState() => _StudiesScreenState();
}

class _StudiesScreenState extends State<StudiesScreen> {
  _StudiesTab _selectedTab = _StudiesTab.homework;

  DateTime get _today => Homework.dateOnly(widget.now);

  Future<void> _editCell(int day, int slot) async {
    final result = await showTimetableCellSheet(
      context,
      title:
          '${TimetableLayout.dayNames[day]} · ${TimetableLayout.slotLabel(slot)}',
      initial: widget.timetable.subjectAt(day, slot),
      suggestions: widget.timetable.subjects,
    );

    if (result != null) {
      widget.onTimetableCellChanged(day, slot, result);
    }
  }

  Future<void> _openHomeworkForm({Homework? existing}) async {
    final result = await showHomeworkFormSheet(
      context,
      today: _today,
      subjects: widget.timetable.subjects,
      initial: existing == null
          ? null
          : HomeworkFormData(
              title: existing.title,
              subject: existing.subject,
              dueDate: existing.dueDate,
            ),
    );

    if (result == null) return;

    if (result.isDelete) {
      if (existing != null) {
        widget.onDeleteHomework(existing);
      }
      return;
    }

    final data = result.data;
    if (data == null) return;

    if (existing == null) {
      widget.onAddHomework(data);
    } else {
      widget.onEditHomework(existing, data);
    }
  }

  String _timeLabel(int hour) {
    final displayHour = hour > 12 ? hour - 12 : hour;
    return '$displayHour:00';
  }

  String _lessonBannerText() {
    final dayIndex = TimetableLayout.dayIndexFor(widget.now);

    if (dayIndex == null) {
      return 'No classes today';
    }

    final currentSlot = TimetableLayout.slotIndexFor(widget.now);

    String? currentSubject;
    String? nextSubject;
    int? nextHour;

    if (currentSlot != null) {
      final subject = widget.timetable.subjectAt(dayIndex, currentSlot);
      if (subject.isNotEmpty) {
        currentSubject = '$subject (${_timeLabel(TimetableLayout.slotStartHours[currentSlot])})';
      }
    }

    final startSlot = currentSlot == null
        ? 0
        : currentSlot + (currentSubject == null ? 0 : 1);

    for (var slot = startSlot;
        slot < TimetableLayout.slotCount;
        slot++) {
      final subject = widget.timetable.subjectAt(dayIndex, slot);

      if (subject.isNotEmpty) {
        nextSubject = subject;
        nextHour = TimetableLayout.slotStartHours[slot];
        break;
      }
    }

    if (currentSubject == null && nextSubject == null) {
      return 'No more classes today';
    }

    if (currentSubject != null && nextSubject != null) {
      return 'Now: $currentSubject · Next: $nextSubject';
    }

    if (currentSubject != null) {
      return 'Now: $currentSubject · No more classes';
    }

    return 'Next: $nextSubject (${_timeLabel(nextHour!)})';
  }

  @override
  Widget build(BuildContext context) {
      final homeworkGroups = HomeworkGroups.from(
      widget.homeworks,
      _today,
      );

    final homeworkCount =
      homeworkGroups.todo.length + homeworkGroups.missed.length;
    return Scaffold(
      backgroundColor: StudiesDesign.page,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(14, 16, 14, 24),
              children: [
                const Text(
                  'Studies',
                  style: StudiesDesign.pageTitle,
                ),
                const SizedBox(height: 2),
                const Text(
                  'Homework quests and weekly timetable.',
                  style: StudiesDesign.pageSubtitle,
                ),

                const SizedBox(height: 12),

               _StudiesTabBar(
                  selectedTab: _selectedTab,
                  homeworkCount: homeworkCount,
                  onChanged: (tab) {
                    setState(() => _selectedTab = tab);
                  },
                ),

                const SizedBox(height: 14),

                _CurrentLessonBanner(
                  text: _lessonBannerText(),
                  onTap: () {
                    setState(() {
                      _selectedTab = _StudiesTab.timetable;
                    });
                  },
                ),

                const SizedBox(height: 16),

                if (_selectedTab == _StudiesTab.homework)
                  HomeworkList(
                    homeworks: widget.homeworks,
                    today: _today,
                    onAdd: () => _openHomeworkForm(),
                    onToggleDone: widget.onToggleHomework,
                    onEdit: (homework) =>
                        _openHomeworkForm(existing: homework),
                    onStartTimer: widget.onStartTimer,
                  )
                else
                  TimetableTable(
                    timetable: widget.timetable,
                    now: widget.now,
                    onCellTap: _editCell,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StudiesTabBar extends StatelessWidget {
  const _StudiesTabBar({
    required this.selectedTab,
    required this.homeworkCount,
    required this.onChanged,
  });

  final _StudiesTab selectedTab;
  final int homeworkCount;
  final ValueChanged<_StudiesTab> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F5F5),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          _TabButton(
            label: 'Homework',
            icon: Icons.assignment_outlined,
            selected: selectedTab == _StudiesTab.homework,
            count: homeworkCount,
            onTap: () => onChanged(_StudiesTab.homework),
          ),
          _TabButton(
            label: 'Timetable',
            icon: Icons.view_week_outlined,
            selected: selectedTab == _StudiesTab.timetable,
            onTap: () => onChanged(_StudiesTab.timetable),
          ),
        ],
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
    this.count,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;
  final int? count;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? StudiesDesign.yellow : Colors.transparent,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 15, color: StudiesDesign.text),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: StudiesDesign.text,
                ),
              ),
              if (selected && label == 'Homework') ...[
                const SizedBox(width: 6),
                Container(
                  constraints: const BoxConstraints(minWidth: 18),
                  height: 18,
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${count ?? 0}',
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: StudiesDesign.text,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _CurrentLessonBanner extends StatelessWidget {
  const _CurrentLessonBanner({
    required this.text,
    required this.onTap,
  });

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: StudiesDesign.blueSoft,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 11,
          ),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.access_time_rounded,
                  size: 19,
                  color: StudiesDesign.text,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      text,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: StudiesDesign.text,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Tap to view full weekly timetable',
                      style: TextStyle(
                        fontSize: 11,
                        color: StudiesDesign.text,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                size: 22,
                color: StudiesDesign.text,
              ),
            ],
          ),
        ),
      ),
    );
  }
}