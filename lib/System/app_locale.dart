import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLocaleController {
  AppLocaleController._();

  static const _preferenceKey = 'app_language_code';
  static const supportedLanguageCodes = {'en', 'ms', 'zh'};
  static final ValueNotifier<Locale> locale = ValueNotifier(
    const Locale('en'),
  );

  static Future<void> load() async {
    final preferences = await SharedPreferences.getInstance();
    final languageCode = preferences.getString(_preferenceKey);
    if (languageCode != null &&
        supportedLanguageCodes.contains(languageCode)) {
      locale.value = Locale(languageCode);
    }
  }

  static Future<void> setLanguage(String languageCode) async {
    if (!supportedLanguageCodes.contains(languageCode)) {
      throw ArgumentError.value(languageCode, 'languageCode');
    }
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_preferenceKey, languageCode);
    locale.value = Locale(languageCode);
  }
}
