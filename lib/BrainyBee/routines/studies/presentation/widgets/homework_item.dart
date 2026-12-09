import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/model/homework_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/homework_date_text.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/studies_design.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/subject_color.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/subject_names.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

class HomeworkItem extends StatelessWidget {
  const HomeworkItem({
    super.key,
    required this.homework,
    required this.today,
    required this.onToggleDone,
    required this.onTap,
    required this.onStartTimer,
  });

  final Homework homework;
  final DateTime today;

  final VoidCallback onToggleDone;
  final VoidCallback onTap;
  final VoidCallback onStartTimer;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final localeName = Localizations.localeOf(context).toString();
    final status = homework.statusOn(today);

    final isDone = status == HomeworkStatus.doneToday ||
        status == HomeworkStatus.archived;

    final isMissed = status == HomeworkStatus.missed;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            _CompletionCircle(
              isDone: isDone,
              onTap: onToggleDone,
              title: homework.title,
            ),

            const SizedBox(width: 4),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    homework.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: StudiesDesign.text,
                      decoration:
                          isDone ? TextDecoration.lineThrough : null,
                      decorationColor: StudiesDesign.secondary,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Wrap(
                    spacing: 7,
                    runSpacing: 3,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (homework.subject.isNotEmpty)
                        _SubjectTag(subject: homework.subject),
                      Text(
                        HomeworkDateText.dueLabel(
                          homework,
                          today,
                          l10n,
                          localeName,
                        ),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: isMissed
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: isMissed
                              ? StudiesDesign.red
                              : StudiesDesign.text,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            if (!isDone)
              _TimerButton(onPressed: onStartTimer),
          ],
        ),
      ),
    );
  }
}

class _CompletionCircle extends StatelessWidget {
  const _CompletionCircle({
    required this.isDone,
    required this.onTap,
    required this.title,
  });

  final bool isDone;
  final VoidCallback onTap;
  final String title;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Semantics(
      button: true,
      checked: isDone,
      label: isDone
          ? l10n.studiesMarkNotDone(title)
          : l10n.studiesMarkDone(title),
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: 38,
          height: 42,
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDone ? StudiesDesign.green : Colors.transparent,
                border: Border.all(
                  color: isDone
                      ? StudiesDesign.green
                      : const Color(0xFFDADADA),
                  width: 1.7,
                ),
              ),
              child: isDone
                  ? const Icon(
                      Icons.check_rounded,
                      size: 15,
                      color: Colors.white,
                    )
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}

class _SubjectTag extends StatelessWidget {
  const _SubjectTag({required this.subject});

  final String subject;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: SubjectColors.of(subject),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        SubjectNames.display(
          subject,
          Localizations.localeOf(context).languageCode,
        ),
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: StudiesDesign.text,
        ),
      ),
    );
  }
}

class _TimerButton extends StatelessWidget {
  const _TimerButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Tooltip(
      message: l10n.studiesStartTimer,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: Container(
          width: 36,
          height: 36,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: StudiesDesign.yellowSoft,
          ),
          child: const Icon(
            Icons.timer_outlined,
            size: 20,
            color: StudiesDesign.text,
          ),
        ),
      ),
    );
  }
}