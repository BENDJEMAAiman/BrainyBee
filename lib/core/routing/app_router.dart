import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

// Main application pages

import 'package:mobile_app_project/BrainyBee/game/flipmatch/presentation/pages/flip_match_page.dart';
import 'package:mobile_app_project/BrainyBee/game/hub/presentation/pages/game_hub_screen.dart';
import 'package:mobile_app_project/BrainyBee/game/sudoku/presentation/pages/sudoku_page.dart';
import 'package:mobile_app_project/BrainyBee/home/presentation/pages/home_screen.dart';
import 'package:mobile_app_project/BrainyBee/presentation/pages/brainybee_shell_screen.dart';
import 'package:mobile_app_project/BrainyBee/profile/presentation/pages/profile_screen.dart';
import 'package:mobile_app_project/BrainyBee/quiz/business_logic/quiz_session_cubit.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/quiz_session_arguments.dart';
import 'package:mobile_app_project/BrainyBee/quiz/presentation/pages/quiz_screen.dart';
import 'package:mobile_app_project/BrainyBee/quiz/presentation/pages/quiz_session_screen.dart';

// Routines pages
import 'package:mobile_app_project/BrainyBee/routines/hub/presentation/pages/hub_page.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/presentation/pages/habits_page.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/pages/studies_page.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/presentation/pages/timer_page.dart';

// Routines models
import 'package:mobile_app_project/BrainyBee/routines/timer/model/timer_target.dart';

// Authentication
import 'package:mobile_app_project/auth/presentation/pages/congratulations.dart';
import 'package:mobile_app_project/auth/presentation/pages/sign_in.dart';
import 'package:mobile_app_project/auth/presentation/pages/forgot_password_page.dart';
import 'package:mobile_app_project/auth/presentation/pages/check_email_page.dart';
import 'package:mobile_app_project/auth/presentation/pages/sign_up.dart';

// Dependencies and routes
import 'package:mobile_app_project/core/dependecy_injection/repositories.dart';
import 'package:mobile_app_project/core/routing/routes.dart';

// Onboarding and splash
import 'package:mobile_app_project/onboarding/business_logic/onboarding_cubit.dart';
import 'package:mobile_app_project/onboarding/presentation/pages/onboarding_page.dart';
import 'package:mobile_app_project/splash/business_logic/splash_cubit.dart';
import 'package:mobile_app_project/splash/presentation/splash_page.dart';

import 'package:mobile_app_project/BrainyBee/quiz/business_logic/oak_quiz_cubit.dart';
import 'package:mobile_app_project/BrainyBee/quiz/presentation/pages/category_quiz_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: Routes.splash,

  routes: [
    // Main application shell
    ShellRoute(
      builder: (context, state, child) {
        return BrainyShellScreen(location: state.uri.toString(), child: child);
      },

      routes: [
        GoRoute(
          path: Routes.home,
          builder: (context, state) => const HomeScreen(),
        ),

        // Routines Hub
        GoRoute(
          path: Routes.routines,
          builder: (context, state) => HubPage(
            habitRepository: habitRepository,
            studiesRepository: studiesRepository,
            timerRepository: timerRepository,
            quoteRepository: quoteRepository,
            onOpenHabits: () {
              context.push(Routes.routinesHabits);
            },
            onOpenStudies: () {
              context.push(Routes.routinesStudies);
            },
            onStartFocus: () {
              context.push(Routes.routinesTimer);
            },
          ),
        ),

        GoRoute(
          path: Routes.quiz,
          builder: (context, state) => const QuizScreen(),
        ),

        // Games Hub
        GoRoute(
          path: Routes.game,
          builder: (context, state) => const GamesHubScreen(),
        ),

        

        GoRoute(
          path: Routes.profile,
          builder: (context, state) => const ProfileScreen(),
        ),
      ],
    ),

    // Routines detail pages (outside ShellRoute)

    // Habits
    GoRoute(
      path: Routes.routinesHabits,
      builder: (context, state) => HabitsPage(repository: habitRepository),
    ),

    // Studies
    GoRoute(
      path: Routes.routinesStudies,
      builder: (context, state) => StudiesPage(
        repository: studiesRepository,
        onStartTimer: (homework) {
          context.push(
            Routes.routinesTimer,
            extra: TimerTarget(
              homeworkId: homework.id,
              title: homework.title,
              subject: homework.subject,
            ),
          );
        },
      ),
    ),

    // Timer
    GoRoute(
      path: Routes.routinesTimer,
      builder: (context, state) {
        final target = state.extra as TimerTarget?;

        return TimerPage(
          repository: timerRepository,
          target: target,

          onExit: () {
            context.pop();
          },

          onMarkHomeworkDone: (homeworkId) async {
            final homeworks = await studiesRepository.watchHomeworks().first;

            for (final homework in homeworks) {
              if (homework.id == homeworkId) {
                await studiesRepository.saveHomework(
                  homework.withCompleted(done: true, today: DateTime.now()),
                );
                break;
              }
            }
          },
        );
      },
    ),

    // Splash
    GoRoute(
      path: Routes.splash,
      builder: (context, state) {
        return BlocProvider(
          create: (_) => SplashCubit(splashRepository),
          child: const SplashPage(),
        );
      },
    ),

    // Onboarding
    GoRoute(
      path: Routes.onboarding,
      builder: (context, state) {
        return BlocProvider(
          create: (_) => OnboardingCubit(onboardingRepository),
          child: const OnboardingPage(),
        );
      },
    ),

    // Authentication
    GoRoute(
      path: Routes.signIn,
      builder: (context, state) => const SignInPage(),
    ),

    GoRoute(
      path: Routes.signUp,
      builder: (context, state) => const SignUpPage(),
    ),

    GoRoute(
      path: Routes.forgotPassword,
      builder: (context, state) => const ForgotPasswordPage(),
    ),

    // Email
    GoRoute(
      path: Routes.checkEmail,
      builder: (context, state) {
        final email = state.extra as String? ?? '';
        return CheckEmailPage(email: email);
      },
    ),

    // Congratulations
    GoRoute(
      path: Routes.congratulations,
      builder: (context, state) => CongratulationsPage(
        onContinue: () {
          context.go(Routes.home);
        },
      ),
    ),

    // Category Quiz
    GoRoute(
      path: Routes.categoryQuiz,
      builder: (context, state) {
        final subject = state.extra as String;

        return BlocProvider(
          create: (_) =>
              OakQuizCubit(oakQuizRepository)
                ..loadLessons(keyStage: 'ks1', subject: subject),
          child: CategoryQuizScreen(subject: subject),
        );
      },
    ),

    // FlipMatch
        GoRoute(
          path: Routes.flipMatch,
          builder: (context, state) => const FlipMatchPage(),
        ),

        // Sudoku
        GoRoute(
          path: Routes.sudoku,
          builder: (context, state) => const SudokuPage(),
        ),

    // Quiz Session
    GoRoute(
      path: Routes.quizSession,
      builder: (context, state) {
        final arguments = state.extra as QuizSessionArguments;

        return BlocProvider(
          create: (_) => QuizSessionCubit()
            ..startSession(
              lesson: arguments.lesson,
              quizType: arguments.quizType.name,
              subject: arguments.subject,
              questions: arguments.questions,
            ),
          child: const QuizSessionScreen(),
        );
      },
    ),
  ],
);
