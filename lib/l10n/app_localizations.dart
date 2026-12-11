import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'BrainyBee'**
  String get appTitle;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @french.
  ///
  /// In en, this message translates to:
  /// **'French'**
  String get french;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @games.
  ///
  /// In en, this message translates to:
  /// **'Games'**
  String get games;

  /// No description provided for @gameHistory.
  ///
  /// In en, this message translates to:
  /// **'Game History'**
  String get gameHistory;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'{count} points'**
  String points(int count);

  /// No description provided for @gameTitle.
  ///
  /// In en, this message translates to:
  /// **'Game!'**
  String get gameTitle;

  /// No description provided for @gameSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ready for today\'s adventure?'**
  String get gameSubtitle;

  /// No description provided for @refreshHistory.
  ///
  /// In en, this message translates to:
  /// **'Refresh history'**
  String get refreshHistory;

  /// No description provided for @historyLoadError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load game history.'**
  String get historyLoadError;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @noGamesCompleted.
  ///
  /// In en, this message translates to:
  /// **'No games completed yet.'**
  String get noGamesCompleted;

  /// No description provided for @difficultyLabel.
  ///
  /// In en, this message translates to:
  /// **'Difficulty'**
  String get difficultyLabel;

  /// No description provided for @scoreLabel.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get scoreLabel;

  /// No description provided for @movesLabel.
  ///
  /// In en, this message translates to:
  /// **'Moves'**
  String get movesLabel;

  /// No description provided for @mistakesLabel.
  ///
  /// In en, this message translates to:
  /// **'Mistakes'**
  String get mistakesLabel;

  /// No description provided for @timeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get timeLabel;

  /// No description provided for @playedLabel.
  ///
  /// In en, this message translates to:
  /// **'Played'**
  String get playedLabel;

  /// No description provided for @elapsedTime.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m {seconds}s'**
  String elapsedTime(int minutes, int seconds);

  /// No description provided for @pairsLabel.
  ///
  /// In en, this message translates to:
  /// **'Pairs'**
  String get pairsLabel;

  /// No description provided for @flipMatch.
  ///
  /// In en, this message translates to:
  /// **'Flip Match'**
  String get flipMatch;

  /// No description provided for @gamePaused.
  ///
  /// In en, this message translates to:
  /// **'Game Paused'**
  String get gamePaused;

  /// No description provided for @pauseMessage.
  ///
  /// In en, this message translates to:
  /// **'Take a break! Resume whenever you are ready.'**
  String get pauseMessage;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @restart.
  ///
  /// In en, this message translates to:
  /// **'Restart'**
  String get restart;

  /// No description provided for @exit.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exit;

  /// No description provided for @amazingWork.
  ///
  /// In en, this message translates to:
  /// **'Amazing Work!'**
  String get amazingWork;

  /// No description provided for @allPairsFound.
  ///
  /// In en, this message translates to:
  /// **'You found all the matching pairs!'**
  String get allPairsFound;

  /// No description provided for @playAgain.
  ///
  /// In en, this message translates to:
  /// **'Play Again'**
  String get playAgain;

  /// No description provided for @backToMenu.
  ///
  /// In en, this message translates to:
  /// **'Back to Menu'**
  String get backToMenu;

  /// No description provided for @chooseDifficulty.
  ///
  /// In en, this message translates to:
  /// **'Choose your difficulty'**
  String get chooseDifficulty;

  /// No description provided for @flipMatchDescription.
  ///
  /// In en, this message translates to:
  /// **'Find all matching pairs and test your memory!'**
  String get flipMatchDescription;

  /// No description provided for @difficultyEasy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get difficultyEasy;

  /// No description provided for @difficultyMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get difficultyMedium;

  /// No description provided for @difficultyHard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get difficultyHard;

  /// No description provided for @pairsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} pairs'**
  String pairsCount(int count);

  /// No description provided for @gridSize.
  ///
  /// In en, this message translates to:
  /// **'{size} × {size} grid'**
  String gridSize(int size);

  /// No description provided for @myGames.
  ///
  /// In en, this message translates to:
  /// **'My Games'**
  String get myGames;

  /// No description provided for @gamesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ready for today\'s adventure'**
  String get gamesSubtitle;

  /// No description provided for @memoryCategory.
  ///
  /// In en, this message translates to:
  /// **'Memory'**
  String get memoryCategory;

  /// No description provided for @logicCategory.
  ///
  /// In en, this message translates to:
  /// **'Logic'**
  String get logicCategory;

  /// No description provided for @resultsCategory.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get resultsCategory;

  /// No description provided for @dailyBrainGoal.
  ///
  /// In en, this message translates to:
  /// **'DAILY BRAIN GOAL'**
  String get dailyBrainGoal;

  /// No description provided for @dailyBrainGoalDescription.
  ///
  /// In en, this message translates to:
  /// **'Play FlipMatch & Sudoku • +50 pts'**
  String get dailyBrainGoalDescription;

  /// No description provided for @sudokuGamePaused.
  ///
  /// In en, this message translates to:
  /// **'Game Paused'**
  String get sudokuGamePaused;

  /// No description provided for @sudokuPauseMessage.
  ///
  /// In en, this message translates to:
  /// **'Take a little break! Resume whenever you are ready.'**
  String get sudokuPauseMessage;

  /// No description provided for @sudokuResumeGame.
  ///
  /// In en, this message translates to:
  /// **'Resume Game'**
  String get sudokuResumeGame;

  /// No description provided for @sudokuWellDone.
  ///
  /// In en, this message translates to:
  /// **'Well Done!'**
  String get sudokuWellDone;

  /// No description provided for @sudokuLevelLabel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get sudokuLevelLabel;

  /// No description provided for @sudokuMenu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get sudokuMenu;

  /// No description provided for @sudokuPlayAgain.
  ///
  /// In en, this message translates to:
  /// **'Play again'**
  String get sudokuPlayAgain;

  /// No description provided for @sudokuMaster.
  ///
  /// In en, this message translates to:
  /// **'SUDOKU MASTER'**
  String get sudokuMaster;

  /// No description provided for @sudokuTime.
  ///
  /// In en, this message translates to:
  /// **'TIME'**
  String get sudokuTime;

  /// No description provided for @sudokuMistakes.
  ///
  /// In en, this message translates to:
  /// **'MISTAKES'**
  String get sudokuMistakes;

  /// No description provided for @sudokuHints.
  ///
  /// In en, this message translates to:
  /// **'HINTS'**
  String get sudokuHints;

  /// No description provided for @sudokuErase.
  ///
  /// In en, this message translates to:
  /// **'Erase'**
  String get sudokuErase;

  /// No description provided for @sudokuHint.
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get sudokuHint;

  /// No description provided for @sudokuInstruction.
  ///
  /// In en, this message translates to:
  /// **'Fill every row, column & box!'**
  String get sudokuInstruction;

  /// No description provided for @sudokuMode.
  ///
  /// In en, this message translates to:
  /// **'Mode'**
  String get sudokuMode;

  /// No description provided for @sudokuMenuDescription.
  ///
  /// In en, this message translates to:
  /// **'Challenge your mind and complete the grid!'**
  String get sudokuMenuDescription;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
