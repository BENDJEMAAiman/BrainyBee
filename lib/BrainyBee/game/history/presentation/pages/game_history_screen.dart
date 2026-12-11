
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:mobile_app_project/BrainyBee/game/data/games_database.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

class GameHistoryScreen extends StatefulWidget {
  const GameHistoryScreen({super.key});

  @override
  State<GameHistoryScreen> createState() => _GameHistoryScreenState();
}

class _GameHistoryScreenState extends State<GameHistoryScreen> {
  late Future<List<Map<String, dynamic>>> _results;

  @override
  void initState() {
    super.initState();
    _loadResults();
  }

  void _loadResults() {
    _results = GamesDatabase.instance.getResults();
  }

  Future<void> _refreshResults() async {
    setState(_loadResults);
    await _results;
  }

  String _formatTime(int seconds, AppLocalizations l10n) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;

    return l10n.elapsedTime(minutes, remainingSeconds);
  }

  String _formatDate(String date) {
    final parsedDate = DateTime.tryParse(date);

    if (parsedDate == null) return date;

    final localDate = parsedDate.toLocal();

    return '${localDate.day.toString().padLeft(2, '0')}/'
        '${localDate.month.toString().padLeft(2, '0')}/'
        '${localDate.year} '
        '${localDate.hour.toString().padLeft(2, '0')}:'
        '${localDate.minute.toString().padLeft(2, '0')}';
  }

  String _localizedGameName(String name, AppLocalizations l10n) {
    switch (name) {
      case 'Flip Match':
        return l10n.flipMatch;
      case 'Sudoku':
        return 'Sudoku';
      default:
        return name;
    }
  }

  String _localizedDifficulty(String difficulty, AppLocalizations l10n) {
    switch (difficulty.toLowerCase()) {
      case 'easy':
        return l10n.difficultyEasy;
      case 'medium':
        return l10n.difficultyMedium;
      case 'hard':
        return l10n.difficultyHard;
      default:
        return difficulty;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(l10n.gameHistory),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF245B35),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _refreshResults,
            tooltip: l10n.refreshHistory,
          ),
        ],
      ),
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _results,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(l10n.historyLoadError),
                  SizedBox(height: 10.h),
                  ElevatedButton(
                    onPressed: _refreshResults,
                    child: Text(l10n.tryAgain),
                  ),
                ],
              ),
            );
          }

          final results = snapshot.data ?? [];

          if (results.isEmpty) {
            return Center(
              child: Text(l10n.noGamesCompleted),
            );
          }

          return RefreshIndicator(
            onRefresh: _refreshResults,
            child: ListView.builder(
              padding: EdgeInsets.all(16.w),
              itemCount: results.length,
              itemBuilder: (context, index) {
                final result = results[index];

                return Container(
                  margin: EdgeInsets.only(bottom: 14.h),
                  padding: EdgeInsets.all(16.w),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF4F6FB),
                    borderRadius: BorderRadius.circular(18.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _localizedGameName(
                          result['game_name'].toString(),
                          l10n,
                        ),
                        style: TextStyle(
                          fontSize: 17.sp,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF245B35),
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        '${l10n.difficultyLabel}: '
                        '${_localizedDifficulty(result['difficulty'].toString(), l10n)}',
                      ),
                      Text('${l10n.scoreLabel}: ${result['score']}'),
                      Text('${l10n.movesLabel}: ${result['moves']}'),
                      Text('${l10n.mistakesLabel}: ${result['mistakes']}'),
                      Text(
                        '${l10n.timeLabel}: '
                        '${_formatTime(result['elapsed_seconds'] as int, l10n)}',
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        '${l10n.playedLabel}: '
                        '${_formatDate(result['played_at'].toString())}',
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
