import 'package:go_router/go_router.dart';

import 'package:mobile_app_project/BrainyBee/habits/data/habit_repository.dart';
import 'package:mobile_app_project/BrainyBee/habits/presentation/habits_page.dart';
import 'package:mobile_app_project/BrainyBee/hub/presentation/hub_page.dart';
import 'package:mobile_app_project/BrainyBee/studies/business_logic/homework_actions.dart';
import 'package:mobile_app_project/BrainyBee/studies/data/studies_respository.dart';
import 'package:mobile_app_project/BrainyBee/studies/presentation/studies_page.dart';
import 'package:mobile_app_project/BrainyBee/timer/data/timer_repository.dart';
import 'package:mobile_app_project/BrainyBee/timer/model/timer_target.dart';
import 'package:mobile_app_project/BrainyBee/timer/presentation/timer_page.dart';

/// The addresses of our pages. All start with /tasks, so they cannot collide
/// with the routes of the other features.
class TasksRoutes {
  TasksRoutes._();

  static const String hub = '/tasks';
  static const String habits = '/tasks/habits';
  static const String studies = '/tasks/studies';
  static const String timer = '/tasks/timer';
}

/// All the routes of the habits / studies / timer features, ready to be added
/// to the app's router:
///
///   GoRouter(routes: [ ...tasksFeatureRoutes(...), ...otherRoutes ])
///
/// The hub page has NO bottom bar of its own. The team's Home page owns the
/// navigation bar and can show [HubPage] in one of its tabs, or open
/// [TasksRoutes.hub].
///
/// The three repositories are created once at startup and handed in, so every
/// page works on the same data.
List<RouteBase> tasksFeatureRoutes({
  required HabitRepository habitRepository,
  required StudiesRepository studiesRepository,
  required TimerRepository timerRepository,
}) {
  return [
    GoRoute(
      path: TasksRoutes.hub,
      builder: (context, state) {
        return HubPage(
          habitRepository: habitRepository,
          studiesRepository: studiesRepository,
          onOpenHabits: () => context.push(TasksRoutes.habits),
          onOpenStudies: () => context.push(TasksRoutes.studies),
          // A quick start: no homework attached.
          onStartFocus: () => context.push(TasksRoutes.timer),
        );
      },
    ),
    GoRoute(
      path: TasksRoutes.habits,
      builder: (context, state) {
        return HabitsPage(repository: habitRepository);
      },
    ),
    GoRoute(
      path: TasksRoutes.studies,
      builder: (context, state) {
        return StudiesPage(
          repository: studiesRepository,
          onStartTimer: (homework) {
            context.push(
              TasksRoutes.timer,
              extra: TimerTarget(
                homeworkId: homework.id,
                title: homework.title,
                subject: homework.subject,
              ),
            );
          },
        );
      },
    ),
    GoRoute(
      path: TasksRoutes.timer,
      builder: (context, state) {
        final target = state.extra is TimerTarget
            ? state.extra as TimerTarget
            : null;

        return TimerPage(
          repository: timerRepository,
          target: target,
          onMarkHomeworkDone: (homeworkId) {
            HomeworkActions.markDone(studiesRepository, homeworkId);
          },
          onExit: () => context.pop(),
        );
      },
    ),
  ];
}