import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/firebase_options.dart';

/// Lets the app show a SnackBar from anywhere (used for notifications that
/// arrive while the app is open). Give it to MaterialApp.router as
/// `scaffoldMessengerKey: messengerKey`.
final GlobalKey<ScaffoldMessengerState> messengerKey =
    GlobalKey<ScaffoldMessengerState>();

/// Runs when a notification arrives while the app is closed or in the
/// background. Android shows the notification itself; this only has to exist.
/// It must be a top-level function.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  debugPrint('Background notification: ${message.notification?.title}');
}

/// Firebase Cloud Messaging (FCM): permission, device registration and
/// showing notifications received while the app is open.
///
/// firebase_messaging 17 replaces the old "FCM token" (getToken) with the
/// Firebase Installation ID (FID): register() + the onRegistered stream.
/// The FID can be pasted in the Firebase console exactly like a token
/// (Messaging > Send test message).
///
/// Android needs this line inside <application> in AndroidManifest.xml:
///   <meta-data android:name="firebase_messaging_installation_id_enabled"
///              android:value="true" />
class NotificationService {
  NotificationService(
    this._messaging,
    this._firestore,
    this._auth, {
    this.onOpened,
  });

  /// Called when the user taps a notification (app in the background or
  /// closed). It receives the message's `data`. The service does not know
  /// about screens or routes: main.dart decides where to go.
  final void Function(Map<String, dynamic> data)? onOpened;

  /// Every device of the app joins this topic, so one message to the topic
  /// reaches all of them (the same idea as `topic = 'Red'` in the lecture).
  static const String defaultTopic = 'brainybee';

  final FirebaseMessaging _messaging;
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  String? _installationId;

  /// Call once after Firebase.initializeApp. It returns quickly: the
  /// permission question and the registration continue in the background, so
  /// the app never waits for them.
  Future<void> init() async {
    debugPrint('FCM: init() called');

    // Subscribe BEFORE register(), so the event is not missed.
    _messaging.onRegistered.listen(
      (id) {
        _installationId = id;
        debugPrint('=========== FCM INSTALLATION ID (copy the line below) ===========');
        debugPrint(id);
        debugPrint('==================================================================');
        unawaited(_saveId(id));
      },
      onError: (Object error) => debugPrint('FCM ERROR (onRegistered): $error'),
    );

    // After sign-in, remember this device under the signed-in user.
    _auth.authStateChanges().listen((user) {
      final id = _installationId;
      if (user != null && id != null) unawaited(_saveId(id));
    });

    // Notification received while the app is open: Android does not show it,
    // so we show it ourselves.
    FirebaseMessaging.onMessage.listen(_showInApp);

    // The user tapped a notification while the app was in the background...
    FirebaseMessaging.onMessageOpenedApp.listen(_handleOpened);

    // ...or while the app was closed (the app was started by the tap).
    unawaited(
      _messaging.getInitialMessage().then((message) {
        if (message != null) _handleOpened(message);
      }),
    );

    unawaited(_registerDevice());
    unawaited(_subscribeToTopic());
  }

  Future<void> _subscribeToTopic() async {
    try {
      await _messaging.subscribeToTopic(defaultTopic);
      debugPrint('FCM: subscribed to topic "$defaultTopic"');
    } catch (e) {
      debugPrint('FCM ERROR (subscribeToTopic): $e');
    }
  }

  /// The extra `data` of a message (for example {"screen": "habits"}) tells
  /// the app what to do when the notification is tapped.
  void _handleOpened(RemoteMessage message) {
    final screen = message.data['screen'];
    debugPrint('FCM: notification opened, data.screen = $screen');
    onOpened?.call(message.data);
  }

  Future<void> _registerDevice() async {
    // Android 13+ asks the user for permission here.
    try {
      final settings = await _messaging.requestPermission();
      debugPrint('FCM permission: ${settings.authorizationStatus}');
    } catch (e) {
      debugPrint('FCM permission error: $e');
    }

    try {
      await _messaging.register();
      debugPrint('FCM: register() finished');
    } catch (e) {
      debugPrint('FCM ERROR (register): $e');
    }
  }

  Future<void> _saveId(String id) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;
    try {
      await _firestore
          .collection('users')
          .doc(uid)
          .collection('fcm_tokens')
          .doc(id)
          .set({
        'token': id,
        'type': 'installation_id',
        'platform': defaultTargetPlatform.name,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      debugPrint('Saving the FCM id failed: $e');
    }
  }

  void _showInApp(RemoteMessage message) {
    final notification = message.notification;
    if (notification == null) return;

    final text = [
      if (notification.title != null) notification.title!,
      if (notification.body != null) notification.body!,
    ].join('\n');

    messengerKey.currentState?.showSnackBar(
      SnackBar(content: Text(text), duration: const Duration(seconds: 5)),
    );
  }
}