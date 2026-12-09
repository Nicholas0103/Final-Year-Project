import 'package:fyp_testing/generated/l10n.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationPreferences {
  static const _enabledKey = 'notifications_enabled';

  static Future<bool> loadEnabled() async {
    final preferences = await SharedPreferences.getInstance();
    return preferences.getBool(_enabledKey) ?? true;
  }

  static Future<void> setEnabled(bool enabled) async {
    final messaging = FirebaseMessaging.instance;

    if (enabled) {
      final permission = await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      if (permission.authorizationStatus == AuthorizationStatus.denied) {
        throw StateError(
          S.current.notificationPermissionIsDeniedEnable,
        );
      }
      await messaging.setAutoInitEnabled(true);
      await messaging.subscribeToTopic('alerts');
    } else {
      await messaging.unsubscribeFromTopic('alerts');
      await messaging.setAutoInitEnabled(false);
    }

    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setBool(_enabledKey, enabled);
    if (!saved) {
      throw StateError(S.current.couldNotSaveTheNotification);
    }
  }
}
