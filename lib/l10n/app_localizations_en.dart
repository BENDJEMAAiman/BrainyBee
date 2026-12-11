// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'BrainyBee';

  @override
  String get profile => 'Profile';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get french => 'French';

  @override
  String get arabic => 'Arabic';

  @override
  String get games => 'Games';

  @override
  String get gameHistory => 'Game History';

  @override
  String get back => 'Back';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get pause => 'Pause';

  @override
  String points(int count) {
    return '$count points';
  }

  @override
  String get gameTitle => 'Game!';

  @override
  String get gameSubtitle => 'Ready for today\'s adventure?';

  @override
  String get refreshHistory => 'Refresh history';

  @override
  String get historyLoadError => 'Unable to load game history.';

  @override
  String get tryAgain => 'Try again';

  @override
  String get noGamesCompleted => 'No games completed yet.';

  @override
  String get difficultyLabel => 'Difficulty';

  @override
  String get scoreLabel => 'Score';

  @override
  String get movesLabel => 'Moves';

  @override
  String get mistakesLabel => 'Mistakes';

  @override
  String get timeLabel => 'Time';

  @override
  String get playedLabel => 'Played';

  @override
  String elapsedTime(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String get pairsLabel => 'Pairs';

  @override
  String get flipMatch => 'Flip Match';

  @override
  String get gamePaused => 'Game Paused';

  @override
  String get pauseMessage => 'Take a break! Resume whenever you are ready.';

  @override
  String get resume => 'Resume';

  @override
  String get restart => 'Restart';

  @override
  String get exit => 'Exit';

  @override
  String get amazingWork => 'Amazing Work!';

  @override
  String get allPairsFound => 'You found all the matching pairs!';

  @override
  String get playAgain => 'Play Again';

  @override
  String get backToMenu => 'Back to Menu';

  @override
  String get chooseDifficulty => 'Choose your difficulty';

  @override
  String get flipMatchDescription =>
      'Find all matching pairs and test your memory!';

  @override
  String get difficultyEasy => 'Easy';

  @override
  String get difficultyMedium => 'Medium';

  @override
  String get difficultyHard => 'Hard';

  @override
  String pairsCount(int count) {
    return '$count pairs';
  }

  @override
  String gridSize(int size) {
    return '$size × $size grid';
  }

  @override
  String get myGames => 'My Games';

  @override
  String get gamesSubtitle => 'Ready for today\'s adventure';

  @override
  String get memoryCategory => 'Memory';

  @override
  String get logicCategory => 'Logic';

  @override
  String get resultsCategory => 'Results';

  @override
  String get dailyBrainGoal => 'DAILY BRAIN GOAL';

  @override
  String get dailyBrainGoalDescription => 'Play FlipMatch & Sudoku • +50 pts';

  @override
  String get sudokuGamePaused => 'Game Paused';

  @override
  String get sudokuPauseMessage =>
      'Take a little break! Resume whenever you are ready.';

  @override
  String get sudokuResumeGame => 'Resume Game';

  @override
  String get sudokuWellDone => 'Well Done!';

  @override
  String get sudokuLevelLabel => 'Level';

  @override
  String get sudokuMenu => 'Menu';

  @override
  String get sudokuPlayAgain => 'Play again';

  @override
  String get sudokuMaster => 'SUDOKU MASTER';

  @override
  String get sudokuTime => 'TIME';

  @override
  String get sudokuMistakes => 'MISTAKES';

  @override
  String get sudokuHints => 'HINTS';

  @override
  String get sudokuErase => 'Erase';

  @override
  String get sudokuHint => 'Hint';

  @override
  String get sudokuInstruction => 'Fill every row, column & box!';

  @override
  String get sudokuMode => 'Mode';

  @override
  String get sudokuMenuDescription =>
      'Challenge your mind and complete the grid!';
}
