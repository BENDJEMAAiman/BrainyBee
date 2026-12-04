
class SudokuCell {
  int value;
  final int solution;
  final bool fixed;
  bool error;

  SudokuCell({
    required this.value,
    required this.solution,
    required this.fixed,
    this.error = false,
  });
}
