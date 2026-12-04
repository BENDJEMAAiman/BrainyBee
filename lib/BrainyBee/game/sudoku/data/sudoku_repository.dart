
import 'package:mobile_app_project/BrainyBee/game/sudoku/data/sudoku_generator.dart';
import 'package:mobile_app_project/BrainyBee/game/sudoku/model/sudoku_config.dart';
import 'package:mobile_app_project/BrainyBee/game/sudoku/model/sudoku_puzzle.dart';

class SudokuRepository {
  SudokuPuzzle generatePuzzle(SudokuConfig config) {
    return SudokuGenerator.generate(
      size: config.size,
      boxRows: config.boxRows,
      boxCols: config.boxCols,
      clues: config.clues,
    );
  }
}
