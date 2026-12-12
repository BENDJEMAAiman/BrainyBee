import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_app_project/BrainyBee/game/flipmatch/presentation/widgets/game_header.dart';
import 'package:mobile_app_project/BrainyBee/quiz/business_logic/quiz_session_cubit.dart';
import 'package:mobile_app_project/BrainyBee/quiz/business_logic/quiz_session_state.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_question_model.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/quiz_session_arguments.dart';
import 'package:mobile_app_project/BrainyBee/quiz/presentation/widgets/matching_question_widget.dart';
import 'package:mobile_app_project/BrainyBee/quiz/presentation/widgets/multiple_choice_question_widget.dart';
import 'package:mobile_app_project/BrainyBee/quiz/presentation/widgets/order_question_widget.dart';
import 'package:mobile_app_project/BrainyBee/quiz/presentation/widgets/short_answer_question_widget.dart';
import 'package:mobile_app_project/core/constants/app_assets.dart';

import 'package:mobile_app_project/BrainyBee/quiz/model/oak_answer_model.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_image_model.dart';
import 'package:mobile_app_project/BrainyBee/quiz/business_logic/quiz_session_answer.dart';
import 'package:mobile_app_project/core/routing/routes.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';

class QuizSessionScreen extends StatelessWidget {
  const QuizSessionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.authBackground,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(23.w, 16.h, 23.w, 8.h),
              child: const GameHeader(),
            ),
            Expanded(
              child: BlocBuilder<QuizSessionCubit, QuizSessionState>(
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInProgress(BuildContext context, QuizSessionInProgress state) {
    final question = state.currentQuestion;

    final progress = (state.currentQuestionIndex + 1) / state.totalQuestions;

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            state.lesson.lessonTitle,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF303030),
            ),
          ),

          SizedBox(height: 18.h),

          Container(
            padding: EdgeInsets.all(15.w),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF8E6),
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: const Color(0xFFF4E8C9)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Your progress',
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF66552E),
                      ),
                    ),
                    Text(
                      'Question ${state.currentQuestionIndex + 1}'
                      ' of ${state.totalQuestions}',
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF8A7650),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12.h),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 9.h,
                    backgroundColor: Colors.white,
                    valueColor: const AlwaysStoppedAnimation(Color(0xFFFFB800)),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 22.h),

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
                child: SlideTransition(position: slideAnimation, child: child),
              );
            },
            child: _buildQuestionContent(context, state, question),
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
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(17.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18.r),
            border: Border.all(color: const Color(0xFFECE9E0)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (question.hasImage) ...[
                _buildQuestionImage(question),
                SizedBox(height: 18.h),
              ],
              Text(
                question.question,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                  color: const Color(0xFF303030),
                ),
              ),
              SizedBox(height: 12.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF4F5),
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Text(
                  question.questionType.replaceAll('-', ' '),
                  style: TextStyle(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF518D96),
                  ),
                ),
              ),
            ],
          ),
        ),

        SizedBox(height: 18.h),

        if (question.isMultipleChoice)
          MultipleChoiceQuestionWidget(
            question: question,
            isAnswerSubmitted: state.isAnswerSubmitted,
            isCurrentAnswerCorrect: state.isCurrentAnswerCorrect,
            onSubmit: (selectedIndices) {
              context.read<QuizSessionCubit>().submitMultipleChoiceAnswer(
                selectedIndices,
              );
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
              context.read<QuizSessionCubit>().submitOrderAnswer(
                orderedIndices,
              );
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

  Widget _buildCompleted(BuildContext context, QuizSessionCompleted state) {
    final incorrectAnswers = state.totalQuestions - state.correctAnswers;

    final scorePercentage = state.scorePercentage.round();

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Bee illustration
            SvgPicture.asset(
              AppAssets.quizResult,
              height: 190,
              fit: BoxFit.contain,
            ),

            const SizedBox(height: 20),

            // Completion title
            const Text(
              'Quiz Completed!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17243B),
              ),
            ),

            const SizedBox(height: 8),

            Text(
              state.lesson.lessonTitle,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, color: Colors.grey),
            ),

            const SizedBox(height: 24),

            // Score
            Text(
              '$scorePercentage%',
              style: const TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Color(0xFFFFA000),
              ),
            ),

            const Text(
              'Your score',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),

            const SizedBox(height: 24),

            // Correct and incorrect answers
            Row(
              children: [
                Expanded(
                  child: _buildResultStat(
                    value: state.correctAnswers.toString(),
                    label: 'Correct',
                    color: const Color(0xFF22C46B),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildResultStat(
                    value: incorrectAnswers.toString(),
                    label: 'Incorrect',
                    color: Colors.redAccent,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            if (state.hasMistakes) ...[
              const SizedBox(height: 28),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Review Your Mistakes',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF17243B),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Take a look at the questions you got wrong.',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
              ),

              const SizedBox(height: 16),

              ...state.incorrectQuestionIndices.map(
                (questionIndex) => _buildMistakeCard(
                  questionIndex,
                  state.questions[questionIndex],
                  state.answers[questionIndex],
                ),
              ),
            ] else ...[
              const SizedBox(height: 24),
              const Text(
                'Perfect score! You got every question right!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF22C46B),
                ),
              ),
            ],

            // Reward preview
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF4D6),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Icon(Icons.stars_rounded, color: Color(0xFFFFA000), size: 32),
                  SizedBox(height: 6),
                  Text(
                    '+10 Points',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFFFA000),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Reward for completing this quiz',
                    style: TextStyle(fontSize: 13, color: Color(0xFF8A6A24)),
                  ),
                ],
              ),
            ),

            if (state.hasMistakes) ...[
              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFB800),
                    foregroundColor: const Color(0xFF17243B),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {
                    context.push(
                      Routes.quizSession,
                      extra: QuizSessionArguments(
                        subject: state.subject,
                        lesson: state.lesson,
                        quizType: QuizType.values.firstWhere(
                          (type) => type.name == state.quizType,
                        ),
                        questions: state.incorrectQuestions,
                      ),
                    );
                  },
                  child: const Text(
                    'Retry Mistakes',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],

            const SizedBox(height: 28),

            // Back to lessons
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () =>
                    context.go(Routes.categoryQuiz, extra: state.subject),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFB800),
                  foregroundColor: const Color(0xFF17243B),
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Back to Lessons',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMistakeCard(
    int questionIndex,
    OakQuestionModel question,
    QuizSessionAnswer answer,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.redAccent.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Question ${questionIndex + 1}',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.redAccent,
            ),
          ),

          const SizedBox(height: 10),

          Text(
            question.question,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF17243B),
            ),
          ),

          const SizedBox(height: 16),

          _buildAnswerReview(question, answer),
        ],
      ),
    );
  }

  Widget _buildAnswerReview(
    OakQuestionModel question,
    QuizSessionAnswer answer,
  ) {
    final answers = question.answers;

    if (question.isMultipleChoice) {
      final correctIndices = [
        for (int i = 0; i < answers.length; i++)
          if (answers[i].isCorrect) i,
      ];

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildReviewLabel('Your answer', Colors.redAccent),
          if (answer.selectedAnswerIndices.isEmpty)
            _buildReviewText('No answer selected')
          else
            ...answer.selectedAnswerIndices.map(
              (i) => _buildRawAnswerContent(answers[i].content),
            ),

          const SizedBox(height: 12),

          _buildReviewLabel('Correct answer', const Color(0xFF22C46B)),
          ...correctIndices.map(
            (i) => _buildRawAnswerContent(answers[i].content),
          ),
        ],
      );
    }

    if (question.isShortAnswer) {
      final correctAnswers = answers.where((a) => a.isCorrect);

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildReviewLabel('Your answer', Colors.redAccent),
          _buildReviewText(
            answer.textAnswer?.isNotEmpty == true
                ? answer.textAnswer!
                : 'No answer entered',
          ),

          const SizedBox(height: 12),

          _buildReviewLabel('Correct answer', const Color(0xFF22C46B)),
          ...correctAnswers.map((a) => _buildRawAnswerContent(a.content)),
        ],
      );
    }

    if (question.isMatch) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildReviewLabel('Your matches', Colors.redAccent),

          if (answer.matchPairs.isEmpty)
            _buildReviewText('No matches submitted'),

          ...answer.matchPairs.entries.map((entry) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Expanded(
                    child: _buildRawAnswerContent(
                      answers[entry.key].matchOption,
                    ),
                  ),
                  const Icon(Icons.arrow_forward, size: 18),
                  Expanded(
                    child: _buildRawAnswerContent(
                      answers[entry.value].correctChoice,
                    ),
                  ),
                ],
              ),
            );
          }),

          const SizedBox(height: 12),

          _buildReviewLabel('Correct matches', const Color(0xFF22C46B)),

          ...List.generate(answers.length, (i) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Expanded(
                    child: _buildRawAnswerContent(answers[i].matchOption),
                  ),
                  const Icon(Icons.arrow_forward, size: 18),
                  Expanded(
                    child: _buildRawAnswerContent(answers[i].correctChoice),
                  ),
                ],
              ),
            );
          }),
        ],
      );
    }

    if (question.isOrder) {
      final correctOrder = List.generate(answers.length, (i) => i)
        ..sort(
          (a, b) => (answers[a].order ?? 0).compareTo(answers[b].order ?? 0),
        );

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildReviewLabel('Your order', Colors.redAccent),

          ...answer.orderedAnswerIndices.map(
            (i) => _buildRawAnswerContent(answers[i].content),
          ),

          const SizedBox(height: 12),

          _buildReviewLabel('Correct order', const Color(0xFF22C46B)),

          ...correctOrder.map(
            (i) => _buildRawAnswerContent(answers[i].content),
          ),
        ],
      );
    }

    return const SizedBox.shrink();
  }

  Widget _buildReviewLabel(String label, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  Widget _buildReviewText(String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(value, style: const TextStyle(fontSize: 14)),
    );
  }

  Widget _buildRawAnswerContent(dynamic content) {
    if (content is OakAnswerContentModel) {
      if (content.textContent != null) {
        return _buildReviewText(content.textContent!);
      }

      return _buildRawAnswerContent(content.imageContent);
    }

    if (content is String) {
      return _buildReviewText(content);
    }

    if (content is OakImageModel) {
      final url = content.url;

      if (url == null || url.isEmpty) {
        return _buildReviewText('Image unavailable');
      }

      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Image.network(
          url,
          height: 80,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) =>
              _buildReviewText('Unable to load image'),
        ),
      );
    }

    return _buildReviewText('Answer unavailable');
  }

  Widget _buildResultStat({
    required String value,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 14, color: color)),
        ],
      ),
    );
  }
}
