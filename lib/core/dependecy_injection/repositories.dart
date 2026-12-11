import 'dart:async';

//auth
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'package:mobile_app_project/BrainyBee/quiz/data/oak_quiz_repository.dart';
import 'package:mobile_app_project/BrainyBee/quiz/data/oak_quiz_web_service.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/data/sqlite_habit_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/data/quote_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/data/quote_web_service.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/data/sqlite_studies_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/data/sqlite_timer_repository.dart';
import 'package:mobile_app_project/auth/data/auth_repository.dart';
import 'package:mobile_app_project/auth/data/auth_web_service.dart';
import 'package:mobile_app_project/core/cloud/firestore_remote_store.dart';
import 'package:mobile_app_project/core/cloud/remote_store.dart';
import 'package:mobile_app_project/core/database/app_database.dart';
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

// Database + cloud copy (Firestore)
late AppDatabase appDatabase;
late RemoteStore cloudSync;

// Routines repositories (SQLite + Firestore).
// They still implement HabitRepository / StudiesRepository / TimerRepository,
// so the Cubits and pages are unchanged.
late SqliteHabitRepository habitRepository;
late SqliteStudiesRepository studiesRepository;
late SqliteTimerRepository timerRepository;

// External service (ZenQuotes API) for the hub's quote of the day
late QuoteRepository quoteRepository;

// Oak Quiz
const String oakApiKey = String.fromEnvironment('OAK_API_KEY');

late DioClient oakDioClient;
late OakQuizWebService oakQuizWebService;
late OakQuizRepository oakQuizRepository;

Future<void> initializeDependencies() async {
  sharedPreferences = await SharedPreferences.getInstance();

  splashRepository = SplashRepository(sharedPreferences);
  onboardingRepository = OnboardingRepository(sharedPreferences);

  // Routines: SQLite database with a Firestore copy.
  appDatabase = await AppDatabase.open();
  cloudSync = FirestoreRemoteStore(FirebaseFirestore.instance, firebaseAuth);

  habitRepository = await SqliteHabitRepository.create(
    db: appDatabase,
    cloud: cloudSync,
    prefs: sharedPreferences,
  );
  studiesRepository = await SqliteStudiesRepository.create(
    db: appDatabase,
    cloud: cloudSync,
    prefs: sharedPreferences,
  );
  timerRepository = await SqliteTimerRepository.create(
    db: appDatabase,
    cloud: cloudSync,
    prefs: sharedPreferences,
  );

  // Quote of the day (external service)
  quoteRepository = QuoteRepository(QuoteWebService(), sharedPreferences);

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
    if (user != null) unawaited(syncFromCloud());
  });
}

/// Merges local and cloud data for the signed-in user. Safe to call anytime.
Future<void> syncFromCloud() async {
  await Future.wait([
    habitRepository.pullFromCloud(),
    studiesRepository.pullFromCloud(),
    timerRepository.pullFromCloud(),
  ]);
}