
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:mobile_app_project/BrainyBee/game/data/games_database.dart';
import 'package:mobile_app_project/BrainyBee/game/flipmatch/business_logic/flip_match_cubit.dart';
import 'package:mobile_app_project/BrainyBee/game/flipmatch/business_logic/flip_match_state.dart';
import 'package:mobile_app_project/BrainyBee/game/flipmatch/data/flip_match_repository.dart';
import 'package:mobile_app_project/BrainyBee/game/flipmatch/model/flipmatch_config.dart';
import 'package:mobile_app_project/BrainyBee/game/flipmatch/presentation/pages/flipmatch_screen.dart';
import 'package:mobile_app_project/BrainyBee/game/flipmatch/presentation/pages/flipmatch_menu_screen.dart';

class FlipMatchPage extends StatelessWidget {
  const FlipMatchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FlipMatchCubit(
        FlipMatchRepository(),
        GamesDatabase.instance,
      ),
      child: const _FlipMatchView(),
    );
  }
}

class _FlipMatchView extends StatefulWidget {
  const _FlipMatchView();

  @override
  State<_FlipMatchView> createState() => _FlipMatchViewState();
}

class _FlipMatchViewState extends State<_FlipMatchView> {
  GameConfig? selectedConfig;

  void _startGame(GameConfig config) {
    context.read<FlipMatchCubit>().startGame(config);

    setState(() {
      selectedConfig = config;
    });
  }

  void _exitGame() {
    final cubit = context.read<FlipMatchCubit>();

    if (cubit.state.status == FlipMatchStatus.playing) {
      cubit.pauseGame();
    }

    setState(() {
      selectedConfig = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (selectedConfig == null) {
      return MenuScreen(
        onDifficultySelected: _startGame,
      );
    }

    return GameScreen(
      config: selectedConfig!,
      onExit: _exitGame,
    );
  }
}
