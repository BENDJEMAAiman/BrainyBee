
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile_app_project/BrainyBee/game/flipmatch/business_logic/flip_match_state.dart';
import 'package:mobile_app_project/BrainyBee/game/flipmatch/business_logic/flip_match_cubit.dart';
import 'package:mobile_app_project/BrainyBee/game/flipmatch/model/flipmatch_config.dart';
import 'package:mobile_app_project/BrainyBee/game/flipmatch/presentation/widgets/flipmatch_buttom_section.dart';
import 'package:mobile_app_project/BrainyBee/game/flipmatch/presentation/widgets/flipmatch_statistics.dart';
import 'package:mobile_app_project/BrainyBee/game/flipmatch/presentation/widgets/memory_card.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

class GameScreen extends StatelessWidget {
  final GameConfig config;
  final VoidCallback onExit;

  const GameScreen({
    super.key,
    required this.config,
    required this.onExit,
  });

  String _formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:'
        '${remainingSeconds.toString().padLeft(2, '0')}';
  }

  void _showPauseDialog(BuildContext context) {
    final cubit = context.read<FlipMatchCubit>();
    final l10n = AppLocalizations.of(context)!;

    cubit.pauseGame();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.gamePaused),
          content: Text(l10n.pauseMessage),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                cubit.resumeGame();
              },
              child: Text(l10n.resume),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                cubit.restartGame();
              },
              child: Text(l10n.restart),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                onExit();
              },
              child: Text(l10n.exit),
            ),
          ],
        );
      },
    );
  }

  void _showVictoryDialog(
    BuildContext context,
    FlipMatchState state,
  ) {
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.amazingWork),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.allPairsFound),
              SizedBox(height: 16.h),
              Text('${l10n.movesLabel}: ${state.moves}'),
              Text(
                '${l10n.timeLabel}: ${_formatTime(state.elapsedSeconds)}',
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                context.read<FlipMatchCubit>().restartGame();
              },
              child: Text(l10n.playAgain),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                onExit();
              },
              child: Text(l10n.backToMenu),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return BlocConsumer<FlipMatchCubit, FlipMatchState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          current.status == FlipMatchStatus.won,
      listener: (context, state) {
        _showVictoryDialog(context, state);
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 18.w,
                vertical: 12.h,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        onPressed: onExit,
                        icon: const Icon(Icons.arrow_back_rounded),
                      ),
                      Expanded(
                        child: Text(
                          l10n.flipMatch,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.bold,
                            color: AppColors.headingLarge,
                          ),
                        ),
                      ),
                      SizedBox(width: 48.w),
                    ],
                  ),

                  SizedBox(height: 12.h),

                  GameStatistics(
                    moves: state.moves,
                    elapsedSeconds: state.elapsedSeconds,
                    matchedPairs: state.matchedPairs,
                    totalPairs: config.pairs,
                  ),

                  SizedBox(height: 20.h),

                  Expanded(
                    child: GridView.builder(
                      itemCount: state.cards.length,
                      gridDelegate:
                          SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: config.gridSize,
                        crossAxisSpacing: 10.w,
                        mainAxisSpacing: 10.h,
                        childAspectRatio: 1,
                      ),
                      itemBuilder: (context, index) {
                        final card = state.cards[index];

                        return MemoryCard(
                          card: card,
                          onTap: () {
                            context
                                .read<FlipMatchCubit>()
                                .flipCard(index);
                          },
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 16.h),

                  GameBottomSection(
                    onPause: () => _showPauseDialog(context),
                    points: state.matchedPairs * 100,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
