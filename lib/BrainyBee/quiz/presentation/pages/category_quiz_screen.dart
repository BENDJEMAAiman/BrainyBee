
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:mobile_app_project/BrainyBee/quiz/business_logic/oak_quiz_cubit.dart';
import 'package:mobile_app_project/BrainyBee/quiz/business_logic/oak_quiz_state.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_lesson_model.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/quiz_session_arguments.dart';
import 'package:mobile_app_project/core/routing/routes.dart';

class CategoryQuizScreen extends StatelessWidget {
  final String subject;

  const CategoryQuizScreen({
    super.key,
    required this.subject,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(subject),
      ),
      body: BlocBuilder<OakQuizCubit, OakQuizState>(
        builder: (context, state) {
          if (state is OakQuizLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is OakQuizError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 48,
                    color: Colors.red,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    state.message,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<OakQuizCubit>().loadLessons(
                            keyStage: 'ks2',
                            subject: subject,
                          );
                    },
                    child: const Text('Try Again'),
                  ),
                ],
              ),
            );
          }

          if (state is OakQuizLoaded) {
            if (state.lessons.isEmpty) {
              return const Center(
                child: Text('No lessons available for this subject.'),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.lessons.length,
              itemBuilder: (context, index) {
                final lesson = state.lessons[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    title: Text(lesson.lessonTitle),
                    subtitle: Text(
                      '${lesson.totalQuestions} questions',
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () {
                      _showQuizTypeSheet(context, lesson);
                    },
                  ),
                );
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  void _showQuizTypeSheet(
    BuildContext context,
    OakLessonModel lesson,
  ) {
    showModalBottomSheet(
      context: context,
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lesson.lessonTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                const Text('Choose a quiz to begin'),
                const SizedBox(height: 20),

                // Starter quiz.
                ListTile(
                  leading: const Icon(Icons.play_circle_outline),
                  title: const Text('Starter Quiz'),
                  subtitle: Text(
                    '${lesson.starterQuiz.length} questions',
                  ),
                  enabled: lesson.hasStarterQuiz,
                  onTap: lesson.hasStarterQuiz
                      ? () {
                          Navigator.pop(sheetContext);
                          _openQuizSession(
                            context,
                            lesson,
                            QuizType.starter,
                          );
                        }
                      : null,
                ),

                // Exit quiz.
                ListTile(
                  leading: const Icon(Icons.flag_outlined),
                  title: const Text('Exit Quiz'),
                  subtitle: Text(
                    '${lesson.exitQuiz.length} questions',
                  ),
                  enabled: lesson.hasExitQuiz,
                  onTap: lesson.hasExitQuiz
                      ? () {
                          Navigator.pop(sheetContext);
                          _openQuizSession(
                            context,
                            lesson,
                            QuizType.exit,
                          );
                        }
                      : null,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openQuizSession(
    BuildContext context,
    OakLessonModel lesson,
    QuizType quizType,
  ) {
    context.push(
      Routes.quizSession,
      extra: QuizSessionArguments(
        lesson: lesson,
        quizType: quizType,
      ),
    );
  }
}
