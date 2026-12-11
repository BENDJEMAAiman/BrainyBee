
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:mobile_app_project/BrainyBee/game/sudoku/business_logic/sudoku_cubit.dart';
import 'package:mobile_app_project/BrainyBee/game/sudoku/business_logic/sudoku_state.dart';
import 'package:mobile_app_project/BrainyBee/game/sudoku/data/sudoku_repository.dart';
import 'package:mobile_app_project/BrainyBee/game/sudoku/model/sudoku_config.dart';
import 'package:mobile_app_project/BrainyBee/game/sudoku/presentation/pages/sudoku_menu_screen.dart';
import 'package:mobile_app_project/BrainyBee/game/sudoku/presentation/pages/sudoku_game_screen.dart';

class SudokuPage extends StatefulWidget {
  const SudokuPage({super.key});

  @override
  State<SudokuPage> createState() => _SudokuPageState();
}

class _SudokuPageState extends State<SudokuPage> {
  SudokuConfig? selectedConfig;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SudokuCubit(SudokuRepository()),
      child: Builder(
        builder: (context) {
          return BlocListener<SudokuCubit, SudokuState>(
            listener: (context, state) {
              if (state.status == SudokuStatus.completed) {
                // Completion UI will be handled by the game screen.
              }
            },
            child: selectedConfig == null
                ? SudokuMenuScreen(
                    onDifficultySelected: (config) {
                      setState(() {
                        selectedConfig = config;
                      });

                      context.read<SudokuCubit>().startGame(config);
                    },
                  )
                : SudokuGameScreen(
                    onExit: () {
                      setState(() {
                        selectedConfig = null;
                      });
                    },
                  ),
          );
        },
      ),
    );
  }
}
