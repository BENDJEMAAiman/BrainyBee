
import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_question_model.dart';

class ShortAnswerQuestionWidget extends StatefulWidget {
  final OakQuestionModel question;
  final bool isAnswerSubmitted;
  final bool? isCurrentAnswerCorrect;
  final ValueChanged<String> onSubmit;
  final VoidCallback onNext;

  const ShortAnswerQuestionWidget({
    super.key,
    required this.question,
    required this.isAnswerSubmitted,
    required this.isCurrentAnswerCorrect,
    required this.onSubmit,
    required this.onNext,
  });

  @override
  State<ShortAnswerQuestionWidget> createState() =>
      _ShortAnswerQuestionWidgetState();
}

class _ShortAnswerQuestionWidgetState
    extends State<ShortAnswerQuestionWidget> {
  final TextEditingController _controller = TextEditingController();

  @override
  void didUpdateWidget(covariant ShortAnswerQuestionWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.question != widget.question) {
      _controller.clear();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Write your answer:',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),

        TextField(
          controller: _controller,
          enabled: !widget.isAnswerSubmitted,
          maxLines: 3,
          onChanged: (_) => setState(() {}),
          minLines: 1,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            hintText: 'Enter your answer here...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          onSubmitted: (_) {
            if (!widget.isAnswerSubmitted &&
                _controller.text.trim().isNotEmpty) {
              widget.onSubmit(_controller.text);
            }
          },
        ),

        const SizedBox(height: 16),

        if (!widget.isAnswerSubmitted)
          ElevatedButton(
            onPressed: _controller.text.trim().isEmpty
                ? null
                : () => widget.onSubmit(_controller.text),
            child: const Text('Submit Answer'),
          ),

        if (widget.isAnswerSubmitted) ...[
          Text(
            widget.isCurrentAnswerCorrect == true
                ? 'Correct answer!'
                : 'Not quite. Try to remember the correct answer.',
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
}
