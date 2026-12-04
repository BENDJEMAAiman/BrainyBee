
import 'dart:math';

import 'package:mobile_app_project/BrainyBee/game/sudoku/model/sudoku_puzzle.dart';

class SudokuGenerator {
  static SudokuPuzzle generate({
    required int size,
    required int boxRows,
    required int boxCols,
    required int clues,
  }) {
    final random = Random();

    // Generate a valid base Sudoku pattern.
    final base = List.generate(
      size,
      (r) => List.generate(
        size,
        (c) => (r * boxCols + r ~/ boxRows + c) % size + 1,
      ),
    );

    // Randomize the numbers.
    final numbers = List<int>.generate(size, (i) => i + 1)
      ..shuffle(random);

    // Randomize rows within their box groups.
    final rowGroups = <List<int>>[];

    for (int i = 0; i < size; i += boxRows) {
      rowGroups.add(
        List<int>.generate(boxRows, (j) => i + j)..shuffle(random),
      );
    }

    rowGroups.shuffle(random);
    final rows = rowGroups.expand((group) => group).toList();

    // Randomize columns within their box groups.
    final colGroups = <List<int>>[];

    for (int i = 0; i < size; i += boxCols) {
      colGroups.add(
        List<int>.generate(boxCols, (j) => i + j)..shuffle(random),
      );
    }

    colGroups.shuffle(random);
    final cols = colGroups.expand((group) => group).toList();

    // Build the completed solution.
    final solution = List.generate(
      size,
      (r) => List.generate(
        size,
        (c) => numbers[base[rows[r]][cols[c]] - 1],
      ),
    );

    // Create the playable puzzle.
    final puzzle = solution
        .map((row) => List<int>.from(row))
        .toList();

    // Remove cells until the requested clue count remains.
    final positions = List<int>.generate(size * size, (i) => i)
      ..shuffle(random);

    for (int i = 0; i < size * size - clues; i++) {
      puzzle[positions[i] ~/ size][positions[i] % size] = 0;
    }

    return SudokuPuzzle(puzzle, solution);
  }
}
