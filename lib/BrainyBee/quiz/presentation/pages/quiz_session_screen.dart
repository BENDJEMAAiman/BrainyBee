
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_app_project/BrainyBee/quiz/business_logic/quiz_session_cubit.dart';
import 'package:mobile_app_project/BrainyBee/quiz/business_logic/quiz_session_state.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_question_model.dart';
import 'package:mobile_app_project/BrainyBee/quiz/presentation/widgets/matching_question_widget.dart';
import 'package:mobile_app_project/BrainyBee/quiz/presentation/widgets/multiple_choice_question_widget.dart';
import 'package:mobile_app_project/BrainyBee/quiz/presentation/widgets/order_question_widget.dart';
import 'package:mobile_app_project/BrainyBee/quiz/presentation/widgets/short_answer_question_widget.dart';

class QuizSessionScreen extends StatelessWidget {
  const QuizSessionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Session')),
      body: BlocBuilder<QuizSessionCubit, QuizSessionState>(
        builder: (context, state) {
          if (state is QuizSessionInProgress) {
            return _buildInProgress(context, state);
          }

          if (state is QuizSessionCompleted) {
            return _buildCompleted(context, state);
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Widget _buildInProgress(
    BuildContext context,
    QuizSessionInProgress state,
  ) {
    final question = state.currentQuestion;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            state.lesson.lessonTitle,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),

          LinearProgressIndicator(
            value: (state.currentQuestionIndex + 1) / state.totalQuestions,
          ),
          const SizedBox(height: 8),

          Text(
            'Question ${state.currentQuestionIndex + 1} '
            'of ${state.totalQuestions}',
          ),
          const SizedBox(height: 24),

          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, animation) {
              final slideAnimation = Tween<Offset>(
                begin: const Offset(0.04, 0),
                end: Offset.zero,
              ).animate(animation);

              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: slideAnimation,
                  child: child,
                ),
              );
            },
            child: _buildQuestionContent(
              context,
              state,
              question,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionContent(
    BuildContext context,
    QuizSessionInProgress state,
    OakQuestionModel question,
  ) {
    return Column(
      key: ValueKey(state.currentQuestionIndex),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (question.hasImage) ...[
          _buildQuestionImage(question),
          const SizedBox(height: 16),
        ],

        Text(
          question.question,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 20),

        Text(
          'Question type: ${question.questionType}',
          style: Theme.of(context).textTheme.bodyMedium,
        ),

        const SizedBox(height: 20),

        if (question.isMultipleChoice)
          MultipleChoiceQuestionWidget(
            question: question,
            isAnswerSubmitted: state.isAnswerSubmitted,
            isCurrentAnswerCorrect: state.isCurrentAnswerCorrect,
            onSubmit: (selectedIndices) {
              context
                  .read<QuizSessionCubit>()
                  .submitMultipleChoiceAnswer(selectedIndices);
            },
            onNext: () {
              context.read<QuizSessionCubit>().nextQuestion();
            },
          )
        else if (question.isShortAnswer)
          ShortAnswerQuestionWidget(
            question: question,
            isAnswerSubmitted: state.isAnswerSubmitted,
            isCurrentAnswerCorrect: state.isCurrentAnswerCorrect,
            onSubmit: (text) {
              context.read<QuizSessionCubit>().submitShortAnswer(text);
            },
            onNext: () {
              context.read<QuizSessionCubit>().nextQuestion();
            },
          )
        else if (question.isMatch)
          MatchingQuestionWidget(
            question: question,
            isAnswerSubmitted: state.isAnswerSubmitted,
            isCurrentAnswerCorrect: state.isCurrentAnswerCorrect,
            onSubmit: (matchPairs) {
              context.read<QuizSessionCubit>().submitMatchAnswer(matchPairs);
            },
            onNext: () {
              context.read<QuizSessionCubit>().nextQuestion();
            },
          )
        else if (question.isOrder)
          OrderQuestionWidget(
            question: question,
            isAnswerSubmitted: state.isAnswerSubmitted,
            isCurrentAnswerCorrect: state.isCurrentAnswerCorrect,
            onSubmit: (orderedIndices) {
              context
                  .read<QuizSessionCubit>()
                  .submitOrderAnswer(orderedIndices);
            },
            onNext: () {
              context.read<QuizSessionCubit>().nextQuestion();
            },
          )
        else
          const Center(
            child: Text(
              'This question type is not supported yet.',
              textAlign: TextAlign.center,
            ),
          ),
      ],
    );
  }

  Widget _buildQuestionImage(OakQuestionModel question) {
    final imageUrl = question.questionImage?.url;

    if (imageUrl == null || imageUrl.isEmpty) {
      return const Center(child: Text('Question image unavailable'));
    }

    return Center(
      child: Image.network(
        imageUrl,
        height: 180,
        width: double.infinity,
        fit: BoxFit.contain,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) {
            return child;
          }

          return const SizedBox(
            height: 180,
            child: Center(child: CircularProgressIndicator()),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return const SizedBox(
            height: 100,
            child: Center(child: Text('Unable to load question image')),
          );
        },
      ),
    );
  }

  Widget _buildCompleted(
    BuildContext context,
    QuizSessionCompleted state,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.emoji_events_outlined,
              size: 72,
              color: Colors.amber,
            ),
            const SizedBox(height: 20),

            Text(
              'Quiz Completed!',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),

            Text(state.lesson.lessonTitle),
            const SizedBox(height: 24),

            Text(
              '${state.correctAnswers} / ${state.totalQuestions}',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 8),

            Text('${state.scorePercentage.toStringAsFixed(0)}% correct'),
            const SizedBox(height: 32),

            ElevatedButton(
              onPressed: () => context.pop(),
              child: const Text('Back to Lessons'),
            ),
          ],
        ),
      ),
    );
  }
}
