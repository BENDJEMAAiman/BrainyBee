
import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile_app_project/BrainyBee/game/sudoku/business_logic/sudoku_cubit.dart';
import 'package:mobile_app_project/BrainyBee/game/sudoku/business_logic/sudoku_state.dart';



class SudokuGameScreen extends StatefulWidget {
  final VoidCallback onExit;

  const SudokuGameScreen({
    super.key,
    required this.onExit,
  });

  @override
  State<SudokuGameScreen> createState() => _SudokuGameScreenState();
}

class _SudokuGameScreenState extends State<SudokuGameScreen> {
  final Color bg = const Color(0xFFF3F6FF);
  final Color green = const Color(0xFF22C46B);
  final Color orange = const Color(0xFFFFA000);
  final Color dark = const Color(0xFF17243B);

  Timer? timer;
  int seconds = 0;
  bool paused = false;
  bool completionDialogShown = false;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || paused) return;

      final status = context.read<SudokuCubit>().state.status;

      if (status == SudokuStatus.playing) {
        setState(() => seconds++);
      }
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  String get timeText {
    final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
    final remainingSeconds = (seconds % 60).toString().padLeft(2, '0');

    return '$minutes:$remainingSeconds';
  }

  void _newGame() {
    final cubit = context.read<SudokuCubit>();
    final config = cubit.state.config;

    if (config == null) return;

    setState(() {
      seconds = 0;
      paused = false;
      completionDialogShown = false;
    });

    cubit.startGame(config);
  }

  void _pause() {
    if (paused) return;

    setState(() => paused = true);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22.r),
        ),
        title: const Text(
          'Game Paused',
          textAlign: TextAlign.center,
        ),
        content: const Text(
          'Take a little break! Your progress is saved.',
          textAlign: TextAlign.center,
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              setState(() => paused = false);
            },
            child: const Text('Resume Game'),
          ),
        ],
      ),
    );
  }

  void _showWinDialog(SudokuState state) {
    if (completionDialogShown) return;

    completionDialogShown = true;
    timer?.cancel();

    final config = state.config!;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22.r),
        ),
        title: Column(
          children: [
            const Text(
              '🎉',
              style: TextStyle(fontSize: 48),
            ),
            SizedBox(height: 8.h),
            Text(
              'Well Done!',
              style: TextStyle(
                fontSize: 23.sp,
                fontWeight: FontWeight.bold,
                color: dark,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _result('Level', config.name, config.color),
            _result('Time', timeText, Colors.blue),
            _result('Mistakes', '${state.mistakes}', orange),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              widget.onExit();
            },
            child: const Text('Menu'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              _newGame();

              timer = Timer.periodic(
                const Duration(seconds: 1),
                (_) {
                  if (!mounted || paused) return;

                  if (context.read<SudokuCubit>().state.status ==
                      SudokuStatus.playing) {
                    setState(() => seconds++);
                  }
                },
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: green,
              foregroundColor: Colors.white,
            ),
            child: const Text('Play again'),
          ),
        ],
      ),
    );
  }

  Widget _result(String label, String value, Color color) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 7.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SudokuCubit, SudokuState>(
      listenWhen: (previous, current) =>
          previous.status != SudokuStatus.completed &&
          current.status == SudokuStatus.completed,
      listener: (context, state) {
        _showWinDialog(state);
      },
      builder: (context, state) {
        if (state.status == SudokuStatus.loading ||
            state.board.isEmpty ||
            state.config == null) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        return Scaffold(
          backgroundColor: bg,
          body: SafeArea(
            child: Column(
              children: [
                _header(state),
                _stats(state),
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 5.h,
                      ),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final side = constraints.maxWidth <
                                  constraints.maxHeight
                              ? constraints.maxWidth
                              : constraints.maxHeight;

                          return SizedBox(
                            width: side,
                            height: side,
                            child: _board(state),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                _numberPad(state),
                _bottom(),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _header(SudokuState state) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(
        horizontal: 12.w,
        vertical: 7.h,
      ),
      child: Row(
        children: [
          _headerButton(
            Icons.arrow_back,
            widget.onExit,
          ),
          const Spacer(),
          Column(
            children: [
              Text(
                '${state.config!.name} Mode',
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                  color: dark,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                'SUDOKU MASTER',
                style: TextStyle(
                  fontSize: 9.sp,
                  color: const Color(0xFFB77B24),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          const Spacer(),
          _headerButton(
            Icons.refresh,
            _newGame,
          ),
        ],
      ),
    );
  }

  Widget _headerButton(IconData icon, VoidCallback action) {
    return Material(
      color: bg,
      shape: const CircleBorder(),
      child: IconButton(
        onPressed: action,
        icon: Icon(
          icon,
          color: dark,
          size: 21.sp,
        ),
        constraints: BoxConstraints.tightFor(
          width: 42.w,
          height: 42.w,
        ),
        padding: EdgeInsets.zero,
      ),
    );
  }

  Widget _stats(SudokuState state) {
    return Padding(
      padding: EdgeInsets.fromLTRB(12.w, 7.h, 12.w, 3.h),
      child: Row(
        children: [
          _stat(Icons.timer, timeText, 'TIME', Colors.blue),
          SizedBox(width: 7.w),
          _stat(
            Icons.error_outline,
            '${state.mistakes}',
            'MISTAKES',
            orange,
          ),
          SizedBox(width: 7.w),
          _stat(
            Icons.lightbulb_outline,
            '${3 - state.hintsUsed}',
            'HINTS',
            green,
          ),
        ],
      ),
    );
  }

  Widget _stat(
    IconData icon,
    String value,
    String label,
    Color color,
  ) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 7.h),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 17.sp),
            Text(
              value,
              style: TextStyle(
                color: dark,
                fontWeight: FontWeight.bold,
                fontSize: 14.sp,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                color: Colors.blueGrey,
                fontSize: 8.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _board(SudokuState state) {
    final size = state.config!.size;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: dark, width: 2),
        borderRadius: BorderRadius.circular(7.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 9,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: List.generate(
          size,
          (row) => Expanded(
            child: Row(
              children: List.generate(
                size,
                (col) => Expanded(
                  child: _cell(state, row, col),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _cell(SudokuState state, int row, int col) {
    final cell = state.board[row][col];

    final selected = state.selectedRow == row &&
        state.selectedCol == col;

    final sameRow = state.selectedRow == row;
    final sameCol = state.selectedCol == col;

    final selectedValue = state.selectedRow == null ||
            state.selectedCol == null
        ? 0
        : state.board[state.selectedRow!][state.selectedCol!].value;

    final sameNumber =
        selectedValue != 0 && cell.value == selectedValue;

    Color color = Colors.white;

    if (sameRow || sameCol) {
      color = const Color(0xFFF0F6FF);
    }

    if (sameNumber) {
      color = const Color(0xFFE4F8EB);
    }

    if (selected) {
      color = const Color(0xFFFFE8B8);
    }

    if (cell.error) {
      color = const Color(0xFFFFE1E1);
    }

    final size = state.config!.size;

    final thickRight =
        (col + 1) % state.config!.boxCols == 0 &&
            col != size - 1;

    final thickBottom =
        (row + 1) % state.config!.boxRows == 0 &&
            row != size - 1;

    return GestureDetector(
      onTap: () {
        context.read<SudokuCubit>().selectCell(row, col);
      },
      child: Container(
        decoration: BoxDecoration(
          color: color,
          border: Border(
            right: BorderSide(
              color: dark.withValues(
                alpha: thickRight ? 0.8 : 0.18,
              ),
              width: thickRight ? 2 : 0.5,
            ),
            bottom: BorderSide(
              color: dark.withValues(
                alpha: thickBottom ? 0.8 : 0.18,
              ),
              width: thickBottom ? 2 : 0.5,
            ),
          ),
        ),
        child: Center(
          child: FittedBox(
            child: Text(
              cell.value == 0 ? '' : '${cell.value}',
              style: TextStyle(
                fontSize: 30.sp,
                fontWeight: cell.fixed
                    ? FontWeight.w800
                    : FontWeight.w600,
                color: cell.error
                    ? Colors.red
                    : cell.fixed
                        ? dark
                        : const Color(0xFF168C55),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _numberPad(SudokuState state) {
    final size = state.config!.size;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 10.w,
        vertical: 3.h,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: List.generate(
              size,
              (index) => Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 2.w),
                  child: SizedBox(
                    height: 38.h,
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<SudokuCubit>().enterNumber(
                              index + 1,
                            );
                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: Colors.white,
                        foregroundColor: dark,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(9.r),
                          side: BorderSide(
                            color: green.withValues(alpha: 0.25),
                          ),
                        ),
                      ),
                      child: Text(
                        '${index + 1}',
                        style: TextStyle(
                          fontSize: 17.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 4.h),
          Row(
            children: [
              Expanded(
                child: _action(
                  Icons.backspace_outlined,
                  'Erase',
                  orange,
                  () => context.read<SudokuCubit>().clearCell(),
                ),
              ),
              SizedBox(width: 7.w),
              Expanded(
                child: _action(
                  Icons.lightbulb_outline,
                  'Hint',
                  green,
                  () => context.read<SudokuCubit>().useHint(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _action(
    IconData icon,
    String label,
    Color color,
    VoidCallback action,
  ) {
    return SizedBox(
      height: 32.h,
      child: OutlinedButton.icon(
        onPressed: action,
        icon: Icon(icon, size: 15.sp),
        label: Text(
          label,
          style: TextStyle(
            fontSize: 11.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: color,
          side: BorderSide(
            color: color.withValues(alpha: 0.35),
          ),
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(9.r),
          ),
        ),
      ),
    );
  }

  Widget _bottom() {
    return Padding(
      padding: EdgeInsets.fromLTRB(12.w, 2.h, 12.w, 4.h),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Fill every row, column & box!',
              style: TextStyle(
                color: Colors.blueGrey,
                fontSize: 10.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          TextButton.icon(
            onPressed: _pause,
            icon: Icon(
              Icons.pause_circle_filled,
              size: 16.sp,
            ),
            label: Text(
              'Pause',
              style: TextStyle(
                fontSize: 11.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: TextButton.styleFrom(
              foregroundColor: dark,
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              minimumSize: Size(0, 30.h),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
        ],
      ),
    );
  }
}
