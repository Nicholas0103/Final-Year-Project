import 'dart:async';

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'System/firebase_options.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'Pages/home_page.dart';
import 'System/app_locale.dart';
import 'System/notification_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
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
