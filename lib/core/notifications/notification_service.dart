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

/// Firebase Cloud Messaging (FCM): permission, device token, and showing
/// notifications received while the app is open.
class NotificationService {
  NotificationService(this._messaging, this._firestore, this._auth);

  final FirebaseMessaging _messaging;
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  /// Call once after Firebase.initializeApp.
  Future<void> init() async {
    // Android 13+ asks the user for permission here.
    await _messaging.requestPermission();

    // Remember each device's token under the signed-in user, so a server (or
    // the Firebase console) can send notifications to it.
    _auth.authStateChanges().listen((user) {
      if (user != null) unawaited(_saveCurrentToken());
    });
    _messaging.onTokenRefresh.listen((token) => unawaited(_saveToken(token)));

    // Notification received while the app is open: Android does not show it,
    // so we show it ourselves.
    FirebaseMessaging.onMessage.listen(_showInApp);

    final token = await _messaging.getToken();
    // Copy this from the console to send a test message to this phone.
    debugPrint('FCM token: $token');
  }

  Future<void> _saveCurrentToken() async {
    final token = await _messaging.getToken();
    if (token != null) await _saveToken(token);
  }

  Future<void> _saveToken(String token) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;
    try {
      await _firestore
          .collection('users')
          .doc(uid)
          .collection('fcm_tokens')
          .doc(token)
          .set({
        'token': token,
        'platform': defaultTargetPlatform.name,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      debugPrint('Saving the FCM token failed: $e');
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