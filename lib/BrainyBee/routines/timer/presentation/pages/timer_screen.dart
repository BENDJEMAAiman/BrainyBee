import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/presentation/widgets/duration_picker.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/presentation/widgets/timer_controls.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/presentation/widgets/timer_ring.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/model/timer_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/subject_names.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

class TimerScreen extends StatelessWidget {
  const TimerScreen({
    super.key,
    required this.snapshot,
    required this.onSelectMinutes,
    required this.onStart,
    required this.onPause,
    required this.onResume,
    required this.onReset,
    required this.onStartBreak,
    required this.onMarkHomeworkDone,
    required this.onFinish,
    this.homeworkTitle,
    this.homeworkSubject,
    this.homeworkMarkedDone = false,
  });

  final TimerSnapshot snapshot;

  final String? homeworkTitle;
  final String? homeworkSubject;
  final bool homeworkMarkedDone;

  final ValueChanged<int> onSelectMinutes;

  final VoidCallback onStart;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onReset;
  final VoidCallback onStartBreak;
  final VoidCallback onMarkHomeworkDone;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    final canChooseDuration =
        snapshot.status == TimerStatus.idle &&
        snapshot.phase == TimerPhase.focus;

    final isFinished = snapshot.status == TimerStatus.finished;

    final isBreak = snapshot.phase == TimerPhase.rest;

    return Scaffold(
      backgroundColor: AppColors.authBackground,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(14, 16, 14, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Page heading
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.timerTitle,
                          style: const TextStyle(
                            fontSize: 23,
                            fontWeight: FontWeight.w800,
                            color: AppColors.headingLarge,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.amberMain,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isBreak
                                  ? Icons.free_breakfast_outlined
                                  : Icons.bolt_rounded,
                              size: 15,
                              color: AppColors.brainyLogo,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              isBreak ? l10n.timerBreak : l10n.timerFocus,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: AppColors.headingLarge,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 2),

                  Text(
                    isBreak
                        ? l10n.timerSubtitleBreak
                        : l10n.timerSubtitleFocus,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.textFieldLabel,
                    ),
                  ),

                  // Homework card
                  if (homeworkTitle != null) ...[
                    const SizedBox(height: 16),
                    _HomeworkCard(
                      title: homeworkTitle!,
                      subject: homeworkSubject ?? '',
                    ),
                  ],

                  const SizedBox(height: 16),

                  // Main timer card
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
                    decoration: BoxDecoration(
                      color: AppColors.buttonPrimary,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Column(
                      children: [
                        TimerRing(snapshot: snapshot),

                        if (canChooseDuration) ...[
                          const SizedBox(height: 22),
                          DurationPicker(
                            minutes: snapshot.totalMinutes,
                            onChanged: onSelectMinutes,
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Controls or completion panel
                  if (isFinished)
                    TimerFinishedPanel(
                      snapshot: snapshot,
                      hasHomework: homeworkTitle != null &&
                          !homeworkMarkedDone,
                      onMarkHomeworkDone: onMarkHomeworkDone,
                      onStartBreak: onStartBreak,
                      onStartAnother: onReset,
                      onFinish: onFinish,
                    )
                  else
                    TimerControls(
                      status: snapshot.status,
                      onStart: onStart,
                      onPause: onPause,
                      onResume: onResume,
                      onReset: onReset,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeworkCard extends StatelessWidget {
  const _HomeworkCard({
    required this.title,
    required this.subject,
  });

  final String title;
  final String subject;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: AppColors.buttonPrimary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: AppColors.authBackground,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.menu_book_outlined,
              size: 19,
              color: AppColors.headingLarge,
            ),
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.timerWorkingOn,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textFieldLabel,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.headingLarge,
                  ),
                ),
              ],
            ),
          ),

          if (subject.isNotEmpty) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 9,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: AppColors.amberMain,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                SubjectNames.display(subject, l10n.localeName),
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: AppColors.headingLarge,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}