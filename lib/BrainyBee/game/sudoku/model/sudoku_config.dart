
import 'package:material_ui/material_ui.dart';

enum Difficulty {
  easy,
  medium,
  hard,
}

class SudokuConfig {
  final int size;
  final int boxRows;
  final int boxCols;
  final int clues;
  final String name;
  final Color color;

  const SudokuConfig({
    required this.size,
    required this.boxRows,
    required this.boxCols,
    required this.clues,
    required this.name,
    required this.color,
  });
}
