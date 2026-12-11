import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/data/habit_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/data/sqlite_habit_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/data/quote_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/data/quote_web_service.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/data/sqlite_studies_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/data/studies_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/data/sqlite_timer_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/data/timer_repository.dart';
import 'package:mobile_app_project/core/cloud/firestore_remote_store.dart';
import 'package:mobile_app_project/core/cloud/remote_store.dart';
import 'package:mobile_app_project/core/database/app_database.dart';
import 'package:mobile_app_project/core/database/local_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The app's service locator (GetIt).
///
///   UI  ->  Cubit  ->  abstract repository  ->  implementation
///                                                 |
///                      LocalStore (SQLite)  <-----+----->  RemoteStore (Firebase)
///
/// Cubits and screens only know the abstract classes (HabitRepository,
/// StudiesRepository, TimerRepository). GetIt decides which implementation
/// they get. Everything that names a database product is in THIS file.
final GetIt getIt = GetIt.instance;

/// Registers the whole data layer. Call once at startup, after Firebase is
/// initialized.
Future<void> setupDataLayer(SharedPreferences prefs) async {
  if (getIt.isRegistered<LocalStore>()) return;

  // 1. Local database (SQLite).
  getIt.registerSingleton<LocalStore>(await AppDatabase.open());

  // 2. Cloud database. THIS IS THE ONLY LINE THAT NAMES THE PROVIDER.
  //    To move to Supabase: write a SupabaseRemoteStore (it implements the same
  //    three methods as RemoteStore) and register it here instead.
  getIt.registerLazySingleton<RemoteStore>(
    () => FirestoreRemoteStore(FirebaseFirestore.instance, FirebaseAuth.instance),
  );

  // 3. Feature repositories. Each one saves locally first, then copies to the
  //    RemoteStore. They are registered under their abstract type.
  final habits = await SqliteHabitRepository.create(
    db: getIt<LocalStore>(),
    cloud: getIt<RemoteStore>(),
    prefs: prefs,
  );
  final studies = await SqliteStudiesRepository.create(
    db: getIt<LocalStore>(),
    cloud: getIt<RemoteStore>(),
    prefs: prefs,
  );
  final timer = await SqliteTimerRepository.create(
    db: getIt<LocalStore>(),
    cloud: getIt<RemoteStore>(),
    prefs: prefs,
  );

  getIt.registerSingleton<HabitRepository>(habits);
  getIt.registerSingleton<StudiesRepository>(studies);
  getIt.registerSingleton<TimerRepository>(timer);

  // 4. Merges local and cloud data. Called after sign-in.
  getIt.registerSingleton<SyncService>(SyncService([habits, studies, timer]));

  // 5. External service (quote of the day).
  getIt.registerLazySingleton<QuoteRepository>(
    () => QuoteRepository(QuoteWebService(), prefs),
  );
}