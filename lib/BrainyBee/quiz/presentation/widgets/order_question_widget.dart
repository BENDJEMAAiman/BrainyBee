
import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_question_model.dart';

class OrderQuestionWidget extends StatefulWidget {
  final OakQuestionModel question;
  final bool isAnswerSubmitted;
  final bool? isCurrentAnswerCorrect;
  final ValueChanged<List<int>> onSubmit;
  final VoidCallback onNext;

  const OrderQuestionWidget({
    super.key,
    required this.question,
    required this.isAnswerSubmitted,
    required this.isCurrentAnswerCorrect,
    required this.onSubmit,
    required this.onNext,
  });

  @override
  State<OrderQuestionWidget> createState() =>
      _OrderQuestionWidgetState();
}

class _OrderQuestionWidgetState extends State<OrderQuestionWidget> {
  late List<int> _orderedIndices;

  @override
  void initState() {
    super.initState();
    _initializeOrder();
  }

  void _initializeOrder() {
    _orderedIndices = List.generate(
      widget.question.answers.length,
      (index) => index,
    );
  }

  @override
  void didUpdateWidget(covariant OrderQuestionWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.question != widget.question) {
      _initializeOrder();
    }
  }

  void _reorder(int oldIndex, int newIndex) {
    if (widget.isAnswerSubmitted) return;

    setState(() {
      if (newIndex > oldIndex) {
        newIndex -= 1;
      }

      final item = _orderedIndices.removeAt(oldIndex);
      _orderedIndices.insert(newIndex, item);
    });
  }

  @override
  Widget build(BuildContext context) {
    final answers = widget.question.answers;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          'Drag the items to put them in the correct order.',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 16),

        Expanded(
          child: ReorderableListView.builder(
            itemCount: _orderedIndices.length,
            // ignore: deprecated_member_use
            onReorder: _reorder,
            buildDefaultDragHandles: !widget.isAnswerSubmitted,
            itemBuilder: (context, position) {
              final originalIndex = _orderedIndices[position];
              final answer = answers[originalIndex];

              return Container(
                key: ValueKey(originalIndex),
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.grey.shade300,
                  ),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text('${position + 1}'),
                  ),
                  title: _buildAnswerContent(answer),
                  trailing: widget.isAnswerSubmitted
                      ? null
                      : const Icon(Icons.drag_handle),
                ),
              );
            },
          ),
        ),

        if (!widget.isAnswerSubmitted)
          ElevatedButton(
            onPressed: () {
              widget.onSubmit(List<int>.from(_orderedIndices));
            },
            child: const Text('Submit Order'),
          ),

        if (widget.isAnswerSubmitted) ...[
          Text(
            widget.isCurrentAnswerCorrect == true
                ? 'Correct order!'
                : 'The order is not quite right. Keep practising!',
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
    );
  }

  Widget _buildAnswerContent(dynamic answer) {
    if (answer.isText) {
      return Text(answer.textContent ?? '');
    }

    if (answer.isImage) {
      final imageUrl = answer.imageContent?.url;

      if (imageUrl == null || imageUrl.isEmpty) {
        return const Text('Image unavailable');
      }

      return Image.network(
        imageUrl,
        height: 80,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return const Text('Unable to load image');
        },
      );
    }

    return const Text('Unsupported answer format');
  }
}
