
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:mobile_app_project/firebase_options.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(
  RemoteMessage message,
) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  debugPrint('Background notification received: ${message.messageId}');
}

class NotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  static const String _vapidKey =
      'BCVpSTHX9ajuJLCQBfnwyp24Q3nA6tFJetmj8_rLtcgdi6PRPKKSKveJAUsdiF2L-9imsEKa4cTebXq3nlDa_DE';

  Future<void> initialize() async {
    final settings = await _messaging.requestPermission();

    debugPrint(
      'Notification permission: ${settings.authorizationStatus}',
    );

    final token = await _messaging.getToken(
      vapidKey: kIsWeb ? _vapidKey : null,
    );

    debugPrint('FCM Token: $token');

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('Foreground notification received!');
      debugPrint('Title: ${message.notification?.title}');
      debugPrint('Body: ${message.notification?.body}');
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint('Notification opened: ${message.messageId}');
    });

    final initialMessage = await _messaging.getInitialMessage();

    if (initialMessage != null) {
      debugPrint('App opened from notification: ${initialMessage.messageId}');
    }
  }
}