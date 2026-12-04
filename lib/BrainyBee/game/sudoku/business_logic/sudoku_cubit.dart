import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:mobile_app_project/BrainyBee/game/sudoku/data/sudoku_repository.dart';
import 'package:mobile_app_project/BrainyBee/game/sudoku/model/sudoku_config.dart';
import 'package:mobile_app_project/BrainyBee/game/sudoku/model/sudoku_cell.dart';
import 'package:mobile_app_project/BrainyBee/game/sudoku/business_logic/sudoku_state.dart';

class SudokuCubit extends Cubit<SudokuState> {
  final SudokuRepository repository;

  SudokuCubit(this.repository) : super(const SudokuState());

  // Start a new Sudoku game.
  void startGame(SudokuConfig config) {
    emit(const SudokuState(status: SudokuStatus.loading));

    final generatedPuzzle = repository.generatePuzzle(config);

    final board = List.generate(
      config.size,
      (row) => List.generate(config.size, (col) {
        final value = generatedPuzzle.puzzle[row][col];

        return SudokuCell(
          value: value,
          solution: generatedPuzzle.solution[row][col],
          fixed: value != 0,
        );
      }),
    );

    emit(
      SudokuState(status: SudokuStatus.playing, config: config, board: board),
    );
  }

  // Select a cell on the board.
  void selectCell(int row, int col) {
    if (state.status != SudokuStatus.playing) return;

    if (row < 0 || row >= state.board.length) return;
    if (col < 0 || col >= state.board[row].length) return;

    emit(state.copyWith(selectedRow: row, selectedCol: col));
  }

  // Enter a number in the selected cell.
  void enterNumber(int number) {
    if (state.status != SudokuStatus.playing) return;

    final row = state.selectedRow;
    final col = state.selectedCol;
    final size = state.config?.size;

    if (row == null || col == null || size == null) return;
    if (number < 1 || number > size) return;

    final selectedCell = state.board[row][col];

    // Prefilled cells cannot be changed.
    if (selectedCell.fixed) return;

    final updatedBoard = _copyBoard();

    final isIncorrect = number != selectedCell.solution;

    updatedBoard[row][col] = SudokuCell(
      value: number,
      solution: selectedCell.solution,
      fixed: false,
      error: isIncorrect,
    );

    final updatedMistakes = state.mistakes + (isIncorrect ? 1 : 0);

    final isCompleted = _isBoardCompleted(updatedBoard);

    emit(
      state.copyWith(
        board: updatedBoard,
        mistakes: updatedMistakes,
        status: isCompleted ? SudokuStatus.completed : SudokuStatus.playing,
      ),
    );
  }

  // Clear the selected editable cell.
  void clearCell() {
    if (state.status != SudokuStatus.playing) return;

    final row = state.selectedRow;
    final col = state.selectedCol;

    if (row == null || col == null) return;

    final selectedCell = state.board[row][col];

    if (selectedCell.fixed || selectedCell.value == 0) return;

    final updatedBoard = _copyBoard();

    updatedBoard[row][col] = SudokuCell(
      value: 0,
      solution: selectedCell.solution,
      fixed: false,
    );

    emit(state.copyWith(board: updatedBoard));
  }

  // Reveal the correct answer in the selected cell.
  void useHint() {
    if (state.status != SudokuStatus.playing || state.hintsUsed >= 3) {
      return;
    }

    final row = state.selectedRow;
    final col = state.selectedCol;

    if (row == null || col == null) return;

    final selectedCell = state.board[row][col];

    if (selectedCell.fixed || selectedCell.value == selectedCell.solution) {
      return;
    }

    final updatedBoard = _copyBoard();

    updatedBoard[row][col] = SudokuCell(
      value: selectedCell.solution,
      solution: selectedCell.solution,
      fixed: false,
    );

    final isCompleted = _isBoardCompleted(updatedBoard);

    emit(
      state.copyWith(
        board: updatedBoard,
        hintsUsed: state.hintsUsed + 1,
        status: isCompleted ? SudokuStatus.completed : SudokuStatus.playing,
      ),
    );
  }

  // Create a separate copy of the board before modifying it.
  List<List<SudokuCell>> _copyBoard() {
    return state.board.map((row) {
      return row.map((cell) {
        return SudokuCell(
          value: cell.value,
          solution: cell.solution,
          fixed: cell.fixed,
          error: cell.error,
        );
      }).toList();
    }).toList();
  }

  // Check whether every cell contains its correct answer.
  bool _isBoardCompleted(List<List<SudokuCell>> board) {
    return board.every(
      (row) => row.every((cell) => cell.value == cell.solution),
    );
  }
}
