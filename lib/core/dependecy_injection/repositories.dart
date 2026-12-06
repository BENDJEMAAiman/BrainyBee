





//auth
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mobile_app_project/BrainyBee/quiz/data/oak_quiz_repository.dart';
import 'package:mobile_app_project/BrainyBee/quiz/data/oak_quiz_web_service.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/data/habit_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/data/local_habit_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/data/local_studies_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/data/studies_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/data/local_timer_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/data/timer_repository.dart';
import 'package:mobile_app_project/auth/data/auth_repository.dart';
import 'package:mobile_app_project/auth/data/auth_web_service.dart';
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

// Routines repositories
late HabitRepository habitRepository;
late StudiesRepository studiesRepository;
late TimerRepository timerRepository;


// Oak Quiz
const String oakApiKey = String.fromEnvironment('OAK_API_KEY');

late DioClient oakDioClient;
late OakQuizWebService oakQuizWebService;
late OakQuizRepository oakQuizRepository;


Future<void> initializeDependencies() async {
  sharedPreferences = await SharedPreferences.getInstance();

  splashRepository = SplashRepository(sharedPreferences);
  onboardingRepository = OnboardingRepository(sharedPreferences);
   // Initialize each Routines repository once.
  habitRepository = await LocalHabitRepository.create();
  studiesRepository = await LocalStudiesRepository.create();
  timerRepository = await LocalTimerRepository.create();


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
}