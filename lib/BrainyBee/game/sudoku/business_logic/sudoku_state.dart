
import 'package:mobile_app_project/BrainyBee/game/sudoku/model/sudoku_config.dart';
import 'package:mobile_app_project/BrainyBee/game/sudoku/model/sudoku_cell.dart';

enum SudokuStatus {
  initial,
  loading,
  playing,
  completed,
}

class SudokuState {
  final SudokuStatus status;
  final SudokuConfig? config;
  final List<List<SudokuCell>> board;
  final int? selectedRow;
  final int? selectedCol;
  final int mistakes;
  final int hintsUsed;

  const SudokuState({
    this.status = SudokuStatus.initial,
    this.config,
    this.board = const [],
    this.selectedRow,
    this.selectedCol,
    this.mistakes = 0,
    this.hintsUsed = 0,
  });

  SudokuState copyWith({
    SudokuStatus? status,
    SudokuConfig? config,
    List<List<SudokuCell>>? board,
    int? selectedRow,
    int? selectedCol,
    int? mistakes,
    int? hintsUsed,
  }) {
    return SudokuState(
      status: status ?? this.status,
      config: config ?? this.config,
      board: board ?? this.board,
      selectedRow: selectedRow ?? this.selectedRow,
      selectedCol: selectedCol ?? this.selectedCol,
      mistakes: mistakes ?? this.mistakes,
      hintsUsed: hintsUsed ?? this.hintsUsed,
    );
  }
}
