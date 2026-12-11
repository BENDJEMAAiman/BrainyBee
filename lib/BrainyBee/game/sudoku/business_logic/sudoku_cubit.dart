
import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app_project/BrainyBee/game/data/games_database.dart';
import 'package:mobile_app_project/BrainyBee/game/sudoku/data/sudoku_repository.dart';
import 'package:mobile_app_project/BrainyBee/game/sudoku/model/sudoku_config.dart';
import 'package:mobile_app_project/BrainyBee/game/sudoku/model/sudoku_cell.dart';
import 'package:mobile_app_project/BrainyBee/game/sudoku/business_logic/sudoku_state.dart';

class SudokuCubit extends Cubit<SudokuState> {
  final SudokuRepository repository;
  final GamesDatabase database;

  Timer? _timer;

  SudokuCubit(
    this.repository,
    this.database,
  ) : super(const SudokuState());

  // Start a new Sudoku game.
  void startGame(SudokuConfig config) {
    _timer?.cancel();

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
      SudokuState(
        status: SudokuStatus.playing,
        config: config,
        board: board,
      ),
    );

    _startTimer();
  }

  // Start or restart the game timer.
  void _startTimer() {
    _timer?.cancel();

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) {
        if (state.status == SudokuStatus.playing) {
          emit(
            state.copyWith(
              elapsedSeconds: state.elapsedSeconds + 1,
            ),
          );
        } else {
          _timer?.cancel();
        }
      },
    );
  }

  // Pause the game timer.
  void pauseGame() {
    if (state.status != SudokuStatus.playing) return;

    _timer?.cancel();
    emit(state.copyWith(status: SudokuStatus.paused));
  }

  // Resume the game timer.
  void resumeGame() {
    if (state.status != SudokuStatus.paused) return;

    emit(state.copyWith(status: SudokuStatus.playing));
    _startTimer();
  }

  // Select a cell on the board.
  void selectCell(int row, int col) {
    if (state.status != SudokuStatus.playing) return;

    if (row < 0 || row >= state.board.length) return;
    if (col < 0 || col >= state.board[row].length) return;

    emit(
      state.copyWith(
        selectedRow: row,
        selectedCol: col,
      ),
    );
  }

  // Enter a number in the selected cell.
  Future<void> enterNumber(int number) async {
    if (state.status != SudokuStatus.playing) return;

    final row = state.selectedRow;
    final col = state.selectedCol;
    final size = state.config?.size;

    if (row == null || col == null || size == null) return;
    if (number < 1 || number > size) return;

    final selectedCell = state.board[row][col];

    if (selectedCell.fixed) return;

    final updatedBoard = _copyBoard();
    final isIncorrect = number != selectedCell.solution;

    updatedBoard[row][col] = SudokuCell(
      value: number,
      solution: selectedCell.solution,
      fixed: false,
      error: isIncorrect,
    );

    final updatedMistakes =
        state.mistakes + (isIncorrect ? 1 : 0);

    final updatedMoves = state.moves + 1;
    final isCompleted = _isBoardCompleted(updatedBoard);

    if (isCompleted) {
      _timer?.cancel();
    }

    final currentConfig = state.config;
    final currentHints = state.hintsUsed;
    final currentElapsedSeconds = state.elapsedSeconds;

    emit(
      state.copyWith(
        board: updatedBoard,
        mistakes: updatedMistakes,
        moves: updatedMoves,
        status: isCompleted
            ? SudokuStatus.completed
            : SudokuStatus.playing,
      ),
    );

    if (isCompleted && currentConfig != null) {
      await _saveResult(
        config: currentConfig,
        mistakes: updatedMistakes,
        hintsUsed: currentHints,
        moves: updatedMoves,
        elapsedSeconds: currentElapsedSeconds,
      );
    }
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
  Future<void> useHint() async {
    if (state.status != SudokuStatus.playing ||
        state.hintsUsed >= 3) {
      return;
    }

    final row = state.selectedRow;
    final col = state.selectedCol;

    if (row == null || col == null) return;

    final selectedCell = state.board[row][col];

    if (selectedCell.fixed ||
        selectedCell.value == selectedCell.solution) {
      return;
    }

    final updatedBoard = _copyBoard();

    updatedBoard[row][col] = SudokuCell(
      value: selectedCell.solution,
      solution: selectedCell.solution,
      fixed: false,
    );

    final updatedHintsUsed = state.hintsUsed + 1;
    final isCompleted = _isBoardCompleted(updatedBoard);

    if (isCompleted) {
      _timer?.cancel();
    }

    final currentConfig = state.config;
    final currentMistakes = state.mistakes;
    final currentMoves = state.moves;
    final currentElapsedSeconds = state.elapsedSeconds;

    emit(
      state.copyWith(
        board: updatedBoard,
        hintsUsed: updatedHintsUsed,
        status: isCompleted
            ? SudokuStatus.completed
            : SudokuStatus.playing,
      ),
    );

    if (isCompleted && currentConfig != null) {
      await _saveResult(
        config: currentConfig,
        mistakes: currentMistakes,
        hintsUsed: updatedHintsUsed,
        moves: currentMoves,
        elapsedSeconds: currentElapsedSeconds,
      );
    }
  }

  // Save the completed game result locally.
  Future<void> _saveResult({
    required SudokuConfig config,
    required int mistakes,
    required int hintsUsed,
    required int moves,
    required int elapsedSeconds,
  }) async {
    if (isClosed) return;

    final result = {
      'game_name': 'Sudoku',
      'difficulty': config.name,
      'score': (1000 - (mistakes * 50) - (hintsUsed * 100))
          .clamp(0, 1000),
      'moves': moves,
      'mistakes': mistakes,
      'elapsed_seconds': elapsedSeconds,
      'played_at': DateTime.now().toIso8601String(),
    };

    try {
      await database.saveResult(result);
    } catch (e) {
      // Local history errors should not prevent game completion.
    }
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
      (row) => row.every(
        (cell) => cell.value == cell.solution,
      ),
    );
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
