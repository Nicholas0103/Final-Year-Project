import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'Services/firebase_options.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'Pages/home_page.dart';
import 'System/app_locale.dart';
import 'Services/notification_preferences.dart';
import 'package:flutter/foundation.dart';
import 'package:firebase_app_check/firebase_app_check.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  //* DON'T REMOVE THIS
  await FirebaseAppCheck.instance.activate(
    providerAndroid: kDebugMode
        ? const AndroidDebugProvider(
            debugToken: 'B6B6AF21-B1EF-4AE4-B5AC-56CA1AE08063',
          )
        : const AndroidPlayIntegrityProvider(),
  );

  try {
    await AppLocaleController.load();
  } catch (error, stackTrace) {
    debugPrint('Language preference load failed: $error\n$stackTrace');
  }
  runApp(const SecurityDashboardApp());
  unawaited(_configureNotifications());
}

Future<void> _configureNotifications() async {
  try {
    final notificationsEnabled = await NotificationPreferences.loadEnabled();
    final messaging = FirebaseMessaging.instance;
    await messaging.setAutoInitEnabled(notificationsEnabled);
    if (notificationsEnabled) {
      await messaging.requestPermission(alert: true, badge: true, sound: true);
      await messaging.subscribeToTopic('alerts');
    }
  } catch (error, stackTrace) {
    debugPrint('Notification setup failed: $error\n$stackTrace');
  }
}
