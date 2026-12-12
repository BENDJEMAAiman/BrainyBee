import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/auth/business_logic/auth_cubit.dart';
import 'package:mobile_app_project/core/dependecy_injection/repositories.dart';
import 'package:mobile_app_project/core/locatization/locale_cubit.dart';
import 'package:mobile_app_project/core/locatization/material_fallback_delegate.dart';

import 'package:mobile_app_project/core/notifications/notification_navigation.dart';
import 'package:mobile_app_project/core/notifications/notification_service.dart';
import 'package:mobile_app_project/core/routing/app_router.dart';
import 'package:mobile_app_project/firebase_options.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

/// FOR TESTING: force the app language.
///   Locale('ar')  -> always Arabic
///   Locale('en')  -> always English
///   null          -> use the saved language (LocaleCubit / language switcher)
const Locale? forcedLocale = null;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Needed by DateFormat (weekday and month names) in every language.
  await initializeDateFormatting();

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    debugPrint("Firebase initialized!");
    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    await initializeDependencies();
    await NotificationService(
      FirebaseMessaging.instance,
      FirebaseFirestore.instance,
      FirebaseAuth.instance,
      // Tapping a notification opens the routines hub.
      onOpened: (data) => openHubFromNotification(appRouter),
    ).init();
  } on FirebaseException catch (e) {
    debugPrint('Firebase initialization failed: ${e.message}');
    rethrow;
  } catch (e) {
    debugPrint('Unexpected error during Firebase initialization: $e');
    rethrow;
  }

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return ScreenUtilInit(
          designSize: const Size(375, 812),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (_, child) {
            return MultiBlocProvider(
              providers: [
                BlocProvider(create: (_) => AuthCubit(authRepository)),
                BlocProvider(create: (_) => LocaleCubit(sharedPreferences)),
              ],
              child: BlocBuilder<LocaleCubit, Locale>(
                builder: (context, locale) {
                  return MaterialApp.router(
                    routerConfig: appRouter,
                    debugShowCheckedModeBanner: false,
                    theme: ThemeData(fontFamily: "Nunito"),
                    scaffoldMessengerKey: messengerKey,
                    locale: forcedLocale ?? locale,
                    supportedLocales: AppLocalizations.supportedLocales,
                    localizationsDelegates: const [
                      AppLocalizations.delegate,
                      GlobalWidgetsLocalizations.delegate,
                      GlobalCupertinoLocalizations.delegate,
                      MaterialFallbackLocalizationsDelegate(),
                    ],
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}