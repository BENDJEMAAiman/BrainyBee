import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_answer_model.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_question_model.dart';

class MatchingQuestionWidget extends StatefulWidget {
  final OakQuestionModel question;
  final bool isAnswerSubmitted;
  final bool? isCurrentAnswerCorrect;
  final ValueChanged<Map<int, int>> onSubmit;
  final VoidCallback onNext;

  const MatchingQuestionWidget({
    super.key,
    required this.question,
    required this.isAnswerSubmitted,
    required this.isCurrentAnswerCorrect,
    required this.onSubmit,
    required this.onNext,
  });

  @override
  State<MatchingQuestionWidget> createState() => _MatchingQuestionWidgetState();
}

class _MatchingQuestionWidgetState extends State<MatchingQuestionWidget> {
  final Map<int, int> _matchPairs = {};
  int? _selectedLeftIndex;

  @override
  void didUpdateWidget(covariant MatchingQuestionWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.question != widget.question) {
      _matchPairs.clear();
      _selectedLeftIndex = null;
    }
  }

  void _selectLeft(int index) {
    if (widget.isAnswerSubmitted) return;

    setState(() {
      _selectedLeftIndex = _selectedLeftIndex == index ? null : index;
    });
  }

  void _selectRight(int index) {
    if (widget.isAnswerSubmitted || _selectedLeftIndex == null) {
      return;
    }

    final selectedLeft = _selectedLeftIndex!;

    final existingOwner = _matchPairs.entries
        .where((entry) => entry.value == index)
        .firstOrNull;

    // A choice already assigned to another item cannot be reused.
    if (existingOwner != null && existingOwner.key != selectedLeft) {
      return;
    }

    setState(() {
      if (existingOwner?.key == selectedLeft) {
        _matchPairs.remove(selectedLeft);
      } else {
        _matchPairs[selectedLeft] = index;
      }

      _selectedLeftIndex = null;
    });
  }

  bool _isRightUsed(int index) {
    return _matchPairs.values.contains(index);
  }

  @override
  Widget build(BuildContext context) {
    final answers = widget.question.answers;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Select an item on the left, then its match on the right.',
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 16),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  children: [
                    const Text(
                      'Match',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 12),

                    ...List.generate(answers.length, (index) {
                      final answer = answers[index];

                      return _buildOption(
                        content: answer.matchOption,
                        selected: _selectedLeftIndex == index,
                        matched: _matchPairs.containsKey(index),
                        onTap: () => _selectLeft(index),
                      );
                    }),
                  ],
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  children: [
                    const Text(
                      'With',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 12),

                    ...List.generate(answers.length, (index) {
                      final answer = answers[index];
                      final isUsed = _isRightUsed(index);

                      return _buildOption(
                        content: answer.correctChoice,
                        selected: false,
                        matched: isUsed,
                        onTap: isUsed ? null : () => _selectRight(index),
                      );
                    }),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            'Matched: ${_matchPairs.length} / ${answers.length}',
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 12),

          if (!widget.isAnswerSubmitted)
            ElevatedButton(
              onPressed: _matchPairs.length == answers.length
                  ? () => widget.onSubmit(Map.from(_matchPairs))
                  : null,
              child: const Text('Submit Answer'),
            ),

          if (widget.isAnswerSubmitted) ...[
            Text(
              widget.isCurrentAnswerCorrect == true
                  ? 'All matches are correct!'
                  : 'Some matches are incorrect. Keep practising!',
              textAlign: TextAlign.center,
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
      ),
    );
  }

  Widget _buildOption({
    required OakAnswerContentModel? content,
    required bool selected,
    required bool matched,
    required VoidCallback? onTap,
  }) {
    final borderColor = selected
        ? Colors.blue
        : matched
        ? Colors.green
        : Colors.grey.shade300;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: selected
            ? Colors.blue.withValues(alpha: 0.08)
            : matched
            ? Colors.green.withValues(alpha: 0.08)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor, width: 1.5),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: _buildContent(content),
        ),
      ),
    );
  }

  Widget _buildContent(OakAnswerContentModel? content) {
    if (content == null) {
      return const Text('Missing content');
    }

    if (content.textContent != null) {
      return Text(
        content.textContent!,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 14),
      );
    }

    if (content.imageContent != null) {
      final imageUrl = content.imageContent!.url;

      if (imageUrl == null || imageUrl.isEmpty) {
        return const Text('Image unavailable');
      }

      return Image.network(
        imageUrl,
        height: 100,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return const Text('Unable to load image');
        },
      );
    }

    return const Text('Unsupported content');
  }
}
