
import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_question_model.dart';

class MultipleChoiceQuestionWidget extends StatefulWidget {
  final OakQuestionModel question;
  final bool isAnswerSubmitted;
  final bool? isCurrentAnswerCorrect;
  final ValueChanged<List<int>> onSubmit;
  final VoidCallback onNext;

  const MultipleChoiceQuestionWidget({
    super.key,
    required this.question,
    required this.isAnswerSubmitted,
    required this.isCurrentAnswerCorrect,
    required this.onSubmit,
    required this.onNext,
  });

  @override
  State<MultipleChoiceQuestionWidget> createState() =>
      _MultipleChoiceQuestionWidgetState();
}

class _MultipleChoiceQuestionWidgetState
    extends State<MultipleChoiceQuestionWidget> {
  final Set<int> _selectedIndices = {};

  // Stores original answer indices in randomized display order.
  List<int> _displayedIndices = [];

  @override
  void initState() {
    super.initState();
    _shuffleAnswers();
  }

  void _shuffleAnswers() {
    _displayedIndices = List<int>.generate(
      widget.question.answers.length,
      (index) => index,
    );

    _displayedIndices.shuffle();
  }

  @override
  void didUpdateWidget(
    covariant MultipleChoiceQuestionWidget oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.question != widget.question) {
      _selectedIndices.clear();
      _shuffleAnswers();
    }
  }

  void _toggleAnswer(int index) {
    if (widget.isAnswerSubmitted) return;

    setState(() {
      if (_selectedIndices.contains(index)) {
        _selectedIndices.remove(index);
      } else {
        _selectedIndices.add(index);
      }
    });
  }

  Color _getOptionColor(int index) {
    if (!widget.isAnswerSubmitted) {
      return _selectedIndices.contains(index)
          ? Colors.blue.withValues(alpha: 0.08)
          : Colors.transparent;
    }

    final answer = widget.question.answers[index];

    if (answer.isCorrect) {
      return Colors.green.withValues(alpha: 0.12);
    }

    if (_selectedIndices.contains(index)) {
      return Colors.red.withValues(alpha: 0.12);
    }

    return Colors.transparent;
  }

  Color _getBorderColor(int index) {
    if (!widget.isAnswerSubmitted) {
      return _selectedIndices.contains(index)
          ? Colors.blue
          : Colors.grey.shade300;
    }

    final answer = widget.question.answers[index];

    if (answer.isCorrect) return Colors.green;
    if (_selectedIndices.contains(index)) return Colors.red;

    return Colors.grey.shade300;
  }

  @override
  Widget build(BuildContext context) {
    final answers = widget.question.answers;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Select your answer(s):',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),

        ..._displayedIndices.map((index) {
          final answer = answers[index];

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: _getOptionColor(index),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _getBorderColor(index),
                width: 1.5,
              ),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: widget.isAnswerSubmitted
                  ? null
                  : () => _toggleAnswer(index),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Checkbox(
                      value: _selectedIndices.contains(index),
                      onChanged: widget.isAnswerSubmitted
                          ? null
                          : (_) => _toggleAnswer(index),
                    ),
                    Expanded(
                      child: _buildAnswerContent(answer),
                    ),
                  ],
                ),
              ),
            ),
          );
        }),

        const SizedBox(height: 12),

        if (!widget.isAnswerSubmitted)
          ElevatedButton(
            onPressed: _selectedIndices.isEmpty
                ? null
                : () => widget.onSubmit(
                      _selectedIndices.toList()..sort(),
                    ),
            child: const Text('Submit Answer'),
          ),

        if (widget.isAnswerSubmitted) ...[
          Text(
            widget.isCurrentAnswerCorrect == true
                ? 'Correct answer!'
                : 'Not quite. Review the correct answers above.',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: widget.isCurrentAnswerCorrect == true
                  ? Colors.green
                  : Colors.red,
            ),
          ),
          const SizedBox(height: 16),

          ElevatedButton(
            onPressed: widget.onNext,
            child: const Text('Next Question'),
          ),
        ],
      ],
    );
  }

  Widget _buildAnswerContent(dynamic answer) {
    if (answer.isText) {
      return Text(
        answer.textContent ?? '',
        style: const TextStyle(fontSize: 16),
      );
    }

    if (answer.isImage) {
      final image = answer.imageContent;
      final imageUrl = image?.url;

      if (imageUrl != null && imageUrl.isNotEmpty) {
        return Image.network(
          imageUrl,
          height: 100,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return const Text('Unable to load image');
          },
        );
      }
    }

    return const Text('Unsupported answer format');
  }
}
