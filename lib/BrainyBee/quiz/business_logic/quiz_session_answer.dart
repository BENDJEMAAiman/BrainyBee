
class QuizSessionAnswer {
  final bool? isCorrect;

  /// Original indices selected by the learner.
  /// Used by multiple-choice questions.
  final List<int> selectedAnswerIndices;

  /// Text entered by the learner.
  /// Used by short-answer questions.
  final String? textAnswer;

  /// Maps each match-option index to its selected choice index.
  /// Used by matching questions.
  final Map<int, int> matchPairs;

  /// Original answer indices arranged in the learner's chosen order.
  /// Used by ordering questions.
  final List<int> orderedAnswerIndices;

  const QuizSessionAnswer({
    this.isCorrect,
    this.selectedAnswerIndices = const [],
    this.textAnswer,
    this.matchPairs = const {},
    this.orderedAnswerIndices = const [],
  });

  /// Creates an empty answer before the learner interacts.
  const QuizSessionAnswer.empty()
      : isCorrect = null,
        selectedAnswerIndices = const [],
        textAnswer = null,
        matchPairs = const {},
        orderedAnswerIndices = const [];
}
