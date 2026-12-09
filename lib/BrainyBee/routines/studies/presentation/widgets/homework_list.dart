import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/model/homework_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/homework_item.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/studies_design.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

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
    final l10n = AppLocalizations.of(context);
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
              Expanded(
                child: Text(
                  l10n.studiesTabHomework,
                  style: StudiesDesign.cardTitle,
                ),
              ),
              ElevatedButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add_rounded, size: 17),
                label: Text(
                  l10n.studiesAdd,
                  style: const TextStyle(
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
              title: l10n.studiesSectionTodo,
              count: groups.todo.length,
              icon: Icons.circle_outlined,
              color: StudiesDesign.text,
              topPadding: 10,
            ),

            if (groups.todo.isEmpty)
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(4, 8, 4, 10),
                child: Text(
                  l10n.studiesNothingLeft,
                  style: const TextStyle(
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
                    title: l10n.studiesSectionMissed,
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
                    title: l10n.studiesSectionDoneToday,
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
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: Column(
        children: [
          const Icon(
            Icons.task_alt_rounded,
            size: 38,
            color: StudiesDesign.blue,
          ),
          const SizedBox(height: 8),
          Text(
            l10n.studiesEmptyTitle,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: StudiesDesign.text,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.studiesEmptyMessage,
            style: const TextStyle(
              fontSize: 12,
              color: StudiesDesign.secondary,
            ),
          ),
        ],
      ),
    );
  }
}