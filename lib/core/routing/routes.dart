class Routes {
  Routes._();

  // Splash
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';

  // Authentication
  static const String signIn = '/sign-in';
  static const String signUp = '/sign-up';
  static const String forgotPassword = '/forgot-password';
  static const String congratulations = '/congratulations';

  // Email
  static const String checkEmail = '/check-email';
  static const String checkEmailPassword = '/check-email-password';

  // Main application
  static const String home = '/home';
  static const String routines = '/routines';


  static const String quiz = '/quiz';
  static const String categoryQuiz = '/quiz/category';
  static const String quizSession = '/quiz/session';


  static const String game = '/game';
  static const String profile = '/profile';

  // Routines detail pages
  static const String routinesHabits = '/routines/habits';
  static const String routinesStudies = '/routines/studies';
  static const String routinesTimer = '/routines/timer';

  static const String flipMatch = '/game/flip-match';
  static const String sudoku = '/game/sudoku';

  // Legal pages
  static const String terms = '/terms';
  static const String privacy = '/privacy';
}
