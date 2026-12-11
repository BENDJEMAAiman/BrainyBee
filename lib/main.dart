import 'package:sqflite/sqflite.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import 'package:mobile_app_project/core/notifications/notification_service.dart';
import 'package:mobile_app_project/auth/business_logic/auth_cubit.dart';
import 'package:mobile_app_project/firebase_options.dart';
import 'package:mobile_app_project/core/dependecy_injection/repositories.dart';
import 'package:mobile_app_project/core/routing/app_router.dart';
import 'package:mobile_app_project/core/localization/locale_cubit.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize SQLite for Flutter Web.
  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  }

  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    FirebaseMessaging.onBackgroundMessage(
      firebaseMessagingBackgroundHandler,
    );

    debugPrint("Firebase initialized!");

    await initializeDependencies();

    try {
      await NotificationService().initialize();
    } catch (e) {
      debugPrint('FCM initialization failed: $e');
    }
  } on FirebaseException catch (e) {
    debugPrint('Firebase initialization failed: ${e.message}');
    rethrow;
  } catch (e) {
    debugPrint('Unexpected error during initialization: $e');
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
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => AuthCubit(authRepository),
            ),
            BlocProvider(
              create: (_) => LocaleCubit(),
            ),
          ],
          child: BlocBuilder<LocaleCubit, Locale>(
            builder: (context, locale) {
              return MaterialApp.router(
                routerConfig: appRouter,
                debugShowCheckedModeBanner: false,
                theme: ThemeData(fontFamily: "Nunito"),
                locale: locale,
                supportedLocales:
                    AppLocalizations.supportedLocales,
                localizationsDelegates:
                    AppLocalizations.localizationsDelegates,
              );
            },
          ),
        );
      },
    );
  }
}
