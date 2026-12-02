

import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/model/homework_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/homework_item.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/studies_design.dart';

class HomeworkList extends StatelessWidget {
  const HomeworkList({
    super.key,
    required this.homeworks,
    required this.today,
    required this.onAdd,
    required this.onToggleDone,
    required this.onEdit,
    required this.onStartTimer,
  });

  final List<Homework> homeworks;
  final DateTime today;

  final VoidCallback onAdd;
  final void Function(Homework homework) onToggleDone;
  final void Function(Homework homework) onEdit;
  final void Function(Homework homework) onStartTimer;

  List<Widget> _items(
    List<Homework> items, {
    required Color dividerColor,
  }) {
    final result = <Widget>[];

    for (var i = 0; i < items.length; i++) {
      final homework = items[i];

      result.add(
        HomeworkItem(
          key: ValueKey(homework.id),
          homework: homework,
          today: today,
          onToggleDone: () => onToggleDone(homework),
          onTap: () => onEdit(homework),
          onStartTimer: () => onStartTimer(homework),
        ),
      );

      if (i < items.length - 1) {
        result.add(
          Divider(
            height: 1,
            thickness: 1,
            color: dividerColor,
          ),
        );
      }
    }

    return result;
  }

  @override
  Widget build(BuildContext context) {
    final groups = HomeworkGroups.from(homeworks, today);

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      decoration: BoxDecoration(
        color: StudiesDesign.card,
        borderRadius: BorderRadius.circular(StudiesDesign.radius),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Homework',
                  style: StudiesDesign.cardTitle,
                ),
              ),
              ElevatedButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add_rounded, size: 17),
                label: const Text(
                  'Add',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: StudiesDesign.yellow,
                  foregroundColor: StudiesDesign.text,
                  elevation: 0,
                  minimumSize: const Size(0, 34),
                  padding: const EdgeInsets.symmetric(horizontal: 13),
                  shape: const StadiumBorder(),
                ),
              ),
            ],
          ),

          if (groups.isEmpty)
            const _EmptyHomework()
          else ...[
            _SectionHeader(
              title: 'To do',
              count: groups.todo.length,
              icon: Icons.circle_outlined,
              color: StudiesDesign.text,
              topPadding: 10,
            ),

            if (groups.todo.isEmpty)
              const Padding(
                padding: EdgeInsets.fromLTRB(4, 8, 4, 10),
                child: Text(
                  'Nothing left to do. Nice work!',
                  style: TextStyle(
                    fontSize: 12,
                    color: StudiesDesign.secondary,
                  ),
                ),
              )
            else
              ..._items(
                groups.todo,
                dividerColor: StudiesDesign.divider,
              ),

            if (groups.missed.isNotEmpty)
              _TintedSection(
                color: StudiesDesign.redSoft,
                children: [
                  _SectionHeader(
                    title: 'Missed',
                    count: groups.missed.length,
                    icon: Icons.error_outline_rounded,
                    color: StudiesDesign.text,
                    topPadding: 4,
                  ),
                  ..._items(
                    groups.missed,
                    dividerColor: Colors.white.withValues(alpha: 0.5),
                  ),
                ],
              ),

            if (groups.doneToday.isNotEmpty)
              _TintedSection(
                color: StudiesDesign.greenSoft,
                children: [
                  _SectionHeader(
                    title: 'Done today',
                    count: groups.doneToday.length,
                    icon: Icons.check_circle_outline_rounded,
                    color: StudiesDesign.text,
                    topPadding: 4,
                  ),
                  ..._items(
                    groups.doneToday,
                    dividerColor: Colors.white.withValues(alpha: 0.5),
                  ),
                ],
              ),
          ],
        ],
      ),
    );
  }
}

class _TintedSection extends StatelessWidget {
  const _TintedSection({
    required this.color,
    required this.children,
  });

  final Color color;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.fromLTRB(8, 5, 8, 5),
      decoration: BoxDecoration(
        color: color,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.title,
    required this.count,
    required this.icon,
    required this.color,
    this.topPadding = 10,
  });

  final String title;
  final int count;
  final IconData icon;
  final Color color;
  final double topPadding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: topPadding,
        bottom: 4,
      ),
      child: Row(
        children: [
          Icon(icon, size: 15, color: color),
          const SizedBox(width: 6),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 7,
              vertical: 1,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '$count',
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: StudiesDesign.text,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyHomework extends StatelessWidget {
  const _EmptyHomework();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 30),
      child: Column(
        children: [
          Icon(
            Icons.task_alt_rounded,
            size: 38,
            color: StudiesDesign.blue,
          ),
          SizedBox(height: 8),
          Text(
            'No homework right now',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: StudiesDesign.text,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Tap Add when you get some.',
            style: TextStyle(
              fontSize: 12,
              color: StudiesDesign.secondary,
            ),
          ),
        ],
      ),
    );
  }
}