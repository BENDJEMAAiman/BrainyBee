// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'BrainyBee';

  @override
  String get profile => 'Profil';

  @override
  String get settings => 'Paramètres';

  @override
  String get language => 'Langue';

  @override
  String get english => 'Anglais';

  @override
  String get french => 'Français';

  @override
  String get arabic => 'Arabe';

  @override
  String get games => 'Jeux';

  @override
  String get gameHistory => 'Historique des jeux';

  @override
  String get back => 'Retour';

  @override
  String get save => 'Enregistrer';

  @override
  String get cancel => 'Annuler';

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
  String get refreshHistory => 'Actualiser l\'historique';

  @override
  String get historyLoadError =>
      'Impossible de charger l\'historique des jeux.';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get noGamesCompleted => 'Aucun jeu terminé pour le moment.';

  @override
  String get difficultyLabel => 'Difficulté';

  @override
  String get scoreLabel => 'Score';

  @override
  String get movesLabel => 'Coups';

  @override
  String get mistakesLabel => 'Erreurs';

  @override
  String get timeLabel => 'Temps';

  @override
  String get playedLabel => 'Joué le';

  @override
  String elapsedTime(int minutes, int seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String get pairsLabel => 'Paires';

  @override
  String get flipMatch => 'Jeu de mémoire';

  @override
  String get gamePaused => 'Jeu en pause';

  @override
  String get pauseMessage => 'Fais une pause ! Reprends quand tu es prêt.';

  @override
  String get resume => 'Reprendre';

  @override
  String get restart => 'Recommencer';

  @override
  String get exit => 'Quitter';

  @override
  String get amazingWork => 'Excellent travail !';

  @override
  String get allPairsFound => 'Tu as trouvé toutes les paires !';

  @override
  String get playAgain => 'Rejouer';

  @override
  String get backToMenu => 'Retour au menu';

  @override
  String get chooseDifficulty => 'Choisissez votre difficulté';

  @override
  String get flipMatchDescription =>
      'Trouvez toutes les paires et testez votre mémoire !';

  @override
  String get difficultyEasy => 'Facile';

  @override
  String get difficultyMedium => 'Moyen';

  @override
  String get difficultyHard => 'Difficile';

  @override
  String pairsCount(int count) {
    return '$count paires';
  }

  @override
  String gridSize(int size) {
    return 'Grille de $size × $size';
  }

  @override
  String get myGames => 'Mes jeux';

  @override
  String get gamesSubtitle => 'Prêt pour l\'aventure d\'aujourd\'hui';

  @override
  String get memoryCategory => 'Mémoire';

  @override
  String get logicCategory => 'Logique';

  @override
  String get resultsCategory => 'Résultats';

  @override
  String get dailyBrainGoal => 'OBJECTIF CÉRÉBRAL QUOTIDIEN';

  @override
  String get dailyBrainGoalDescription =>
      'Jouez à FlipMatch et Sudoku • +50 pts';

  @override
  String get sudokuGamePaused => 'Jeu en pause';

  @override
  String get sudokuPauseMessage =>
      'Faites une petite pause ! Reprenez quand vous êtes prêt.';

  @override
  String get sudokuResumeGame => 'Reprendre le jeu';

  @override
  String get sudokuWellDone => 'Bravo !';

  @override
  String get sudokuLevelLabel => 'Niveau';

  @override
  String get sudokuMenu => 'Menu';

  @override
  String get sudokuPlayAgain => 'Rejouer';

  @override
  String get sudokuMaster => 'MAÎTRE DU SUDOKU';

  @override
  String get sudokuTime => 'TEMPS';

  @override
  String get sudokuMistakes => 'ERREURS';

  @override
  String get sudokuHints => 'INDICES';

  @override
  String get sudokuErase => 'Effacer';

  @override
  String get sudokuHint => 'Indice';

  @override
  String get sudokuInstruction => 'Remplissez chaque ligne, colonne et bloc !';

  @override
  String get sudokuMode => 'Mode';

  @override
  String get sudokuMenuDescription =>
      'Faites travailler votre esprit et complétez la grille !';
}
