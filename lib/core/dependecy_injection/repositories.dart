import 'dart:async';

//auth
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mobile_app_project/BrainyBee/quiz/data/oak_quiz_repository.dart';
import 'package:mobile_app_project/BrainyBee/quiz/data/oak_quiz_web_service.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/data/habit_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/data/quote_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/data/studies_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/data/timer_repository.dart';
import 'package:mobile_app_project/auth/data/auth_repository.dart';
import 'package:mobile_app_project/auth/data/auth_web_service.dart';
import 'package:mobile_app_project/core/cloud/remote_store.dart';
import 'package:mobile_app_project/core/dependecy_injection/service_locator.dart';
import 'package:mobile_app_project/core/network/dio_client.dart';
import 'package:mobile_app_project/onboarding/data/onboarding_repository.dart';

import 'package:mobile_app_project/splash/data/splash_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

final firebaseAuth = FirebaseAuth.instance;
final googleSignIn = GoogleSignIn.instance;

final authWebService = AuthWebService(firebaseAuth, googleSignIn);
final authRepository = AuthRepository(authWebService);

// Shared Preferences
late SharedPreferences sharedPreferences;

// Splash
late SplashRepository splashRepository;

//onboarding
late OnboardingRepository onboardingRepository;

// Routines repositories. They now come from the service locator (GetIt), so
// the rest of the app can keep using these names, but the real object (SQLite
// + Firebase today) is chosen in service_locator.dart.
HabitRepository get habitRepository => getIt<HabitRepository>();
StudiesRepository get studiesRepository => getIt<StudiesRepository>();
TimerRepository get timerRepository => getIt<TimerRepository>();
QuoteRepository get quoteRepository => getIt<QuoteRepository>();

// Oak Quiz
const String oakApiKey = String.fromEnvironment('OAK_API_KEY');

late DioClient oakDioClient;
late OakQuizWebService oakQuizWebService;
late OakQuizRepository oakQuizRepository;

Future<void> initializeDependencies() async {
  sharedPreferences = await SharedPreferences.getInstance();

  splashRepository = SplashRepository(sharedPreferences);
  onboardingRepository = OnboardingRepository(sharedPreferences);

  // Local database, cloud copy, routines repositories, quote service.
  await setupDataLayer(sharedPreferences);

  // Oak Quiz
  oakDioClient = DioClient(
    baseUrl: 'https://open-api.thenational.academy',
  );

  oakQuizWebService = OakQuizWebService(
    dioClient: oakDioClient,
    apiKey: oakApiKey,
  );

  oakQuizRepository = OakQuizRepository(
    webService: oakQuizWebService,
  );

  // Whenever someone is signed in (at startup and after login), merge the
  // local data with their cloud copy.
  firebaseAuth.authStateChanges().listen((user) {
    if (user != null) unawaited(getIt<SyncService>().syncAll());
  });
}