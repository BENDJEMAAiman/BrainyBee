import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_app_project/core/routing/routes.dart';

/// Opens the routines hub when the user taps a notification (homework almost
/// due, habit missed today).
///
/// - App in the background: goes to the hub right away.
/// - App closed (the tap started it): waits until the splash screen is done,
///   then goes to the hub, but only if somebody is signed in. A signed-out
///   user must sign in first.
void openHubFromNotification(GoRouter router) {
  // Wait for a frame, so the router is attached to the app.
  WidgetsBinding.instance.addPostFrameCallback((_) {
    String location() =>
        router.routerDelegate.currentConfiguration.uri.toString();

    bool stillStarting() {
      final current = location();
      return current.isEmpty || current == Routes.splash;
    }

    void goToHub() {
      if (FirebaseAuth.instance.currentUser == null) return;
      router.go(Routes.routines);
    }

    if (!stillStarting()) {
      goToHub();
      return;
    }

    void onRouteChanged() {
      if (stillStarting()) return;
      router.routerDelegate.removeListener(onRouteChanged);
      WidgetsBinding.instance.addPostFrameCallback((_) => goToHub());
    }

    router.routerDelegate.addListener(onRouteChanged);
  });

  // Make sure a frame happens, so the callback above actually runs.
  WidgetsBinding.instance.ensureVisualUpdate();
}