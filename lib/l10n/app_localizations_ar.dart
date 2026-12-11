// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'BrainyBee';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get settings => 'الإعدادات';

  @override
  String get language => 'اللغة';

  @override
  String get english => 'الإنجليزية';

  @override
  String get french => 'الفرنسية';

  @override
  String get arabic => 'العربية';

  @override
  String get games => 'الألعاب';

  @override
  String get gameHistory => 'سجل الألعاب';

  @override
  String get back => 'رجوع';

  @override
  String get save => 'حفظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get pause => 'إيقاف مؤقت';

  @override
  String points(int count) {
    return '$count نقطة';
  }

  @override
  String get gameTitle => 'لعبة!';

  @override
  String get gameSubtitle => 'هل أنت مستعد لمغامرة اليوم؟';

  @override
  String get refreshHistory => 'تحديث السجل';

  @override
  String get historyLoadError => 'تعذر تحميل سجل الألعاب.';

  @override
  String get tryAgain => 'حاول مرة أخرى';

  @override
  String get noGamesCompleted => 'لم يتم إكمال أي لعبة بعد.';

  @override
  String get difficultyLabel => 'الصعوبة';

  @override
  String get scoreLabel => 'النقاط';

  @override
  String get movesLabel => 'الحركات';

  @override
  String get mistakesLabel => 'الأخطاء';

  @override
  String get timeLabel => 'الوقت';

  @override
  String get playedLabel => 'تاريخ اللعب';

  @override
  String elapsedTime(int minutes, int seconds) {
    return '$minutes د $seconds ث';
  }

  @override
  String get pairsLabel => 'الأزواج';

  @override
  String get flipMatch => 'لعبة الذاكرة';

  @override
  String get gamePaused => 'اللعبة متوقفة مؤقتًا';

  @override
  String get pauseMessage => 'خذ استراحة! يمكنك المتابعة عندما تكون مستعدًا.';

  @override
  String get resume => 'متابعة';

  @override
  String get restart => 'إعادة اللعب';

  @override
  String get exit => 'خروج';

  @override
  String get amazingWork => 'عمل رائع!';

  @override
  String get allPairsFound => 'لقد وجدت جميع الأزواج المتطابقة!';

  @override
  String get playAgain => 'العب مرة أخرى';

  @override
  String get backToMenu => 'العودة إلى القائمة';

  @override
  String get chooseDifficulty => 'اختر مستوى الصعوبة';

  @override
  String get flipMatchDescription =>
      'اعثر على جميع الأزواج المتطابقة واختبر ذاكرتك!';

  @override
  String get difficultyEasy => 'سهل';

  @override
  String get difficultyMedium => 'متوسط';

  @override
  String get difficultyHard => 'صعب';

  @override
  String pairsCount(int count) {
    return '$count أزواج';
  }

  @override
  String gridSize(int size) {
    return 'شبكة $size × $size';
  }

  @override
  String get myGames => 'ألعابي';

  @override
  String get gamesSubtitle => 'هل أنت مستعد لمغامرة اليوم؟';

  @override
  String get memoryCategory => 'الذاكرة';

  @override
  String get logicCategory => 'المنطق';

  @override
  String get resultsCategory => 'النتائج';

  @override
  String get dailyBrainGoal => 'هدف العقل اليومي';

  @override
  String get dailyBrainGoalDescription => 'العب FlipMatch وSudoku • +50 نقطة';

  @override
  String get sudokuGamePaused => 'اللعبة متوقفة مؤقتًا';

  @override
  String get sudokuPauseMessage =>
      'خذ استراحة قصيرة! يمكنك المتابعة عندما تكون مستعدًا.';

  @override
  String get sudokuResumeGame => 'متابعة اللعبة';

  @override
  String get sudokuWellDone => 'أحسنت!';

  @override
  String get sudokuLevelLabel => 'المستوى';

  @override
  String get sudokuMenu => 'القائمة';

  @override
  String get sudokuPlayAgain => 'العب مرة أخرى';

  @override
  String get sudokuMaster => 'خبير السودوكو';

  @override
  String get sudokuTime => 'الوقت';

  @override
  String get sudokuMistakes => 'الأخطاء';

  @override
  String get sudokuHints => 'التلميحات';

  @override
  String get sudokuErase => 'مسح';

  @override
  String get sudokuHint => 'تلميح';

  @override
  String get sudokuInstruction => 'املأ كل صف وعمود ومربع!';

  @override
  String get sudokuMode => 'وضع';

  @override
  String get sudokuMenuDescription => 'تحدَّ عقلك وأكمل الشبكة!';
}
