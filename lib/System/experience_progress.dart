import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum ExperienceAnswerResult { correct, partial, incorrect }

class ExperienceProgress {
  static const xpPerLevel = 1000;
  static const correctAnswerXp = 100;
  static const partialAnswerXp = 50;
  static const incorrectAnswerXp = 10;
  static const _storageKey = 'learning_experience_v1';

  static final ValueNotifier<int> totalXp = ValueNotifier<int>(0);
  static final Set<String> _awardedAnswerIds = {};
  static Future<void>? _loadFuture;

  static int levelForXp(int xp) => (xp < 0 ? 0 : xp) ~/ xpPerLevel + 1;

  static int pointsFor(ExperienceAnswerResult result) => switch (result) {
    ExperienceAnswerResult.correct => correctAnswerXp,
    ExperienceAnswerResult.partial => partialAnswerXp,
    ExperienceAnswerResult.incorrect => incorrectAnswerXp,
  };

  static Future<void> load() {
    final loaded = _loadFuture;
    if (loaded != null) return loaded;

    final future = _readSavedProgress().catchError((
      Object error,
      StackTrace stackTrace,
    ) {
      _loadFuture = null;
      Error.throwWithStackTrace(error, stackTrace);
    });
    _loadFuture = future;
    return future;
  }

  static Future<void> _readSavedProgress() async {
    final preferences = await SharedPreferences.getInstance();
    final rawValue = preferences.getString(_storageKey);
    if (rawValue == null) return;

    final decoded = jsonDecode(rawValue);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Saved experience progress is invalid.');
    }
    final savedXp = decoded['totalXp'];
    final savedAnswerIds = decoded['awardedAnswerIds'];
    if (savedXp is! int ||
        savedXp < 0 ||
        savedAnswerIds is! List ||
        savedAnswerIds.any((answerId) => answerId is! String)) {
      throw const FormatException('Saved experience progress is invalid.');
    }

    totalXp.value = savedXp;
    _awardedAnswerIds.addAll(savedAnswerIds.cast<String>());
  }

  static Future<int> recordAnswer({
    required String answerId,
    required ExperienceAnswerResult result,
  }) => _recordXp(awardId: answerId, xp: pointsFor(result));

  static Future<int> recordBonusXp({
    required String bonusId,
    required int xp,
  }) {
    if (bonusId.trim().isEmpty) {
      throw ArgumentError.value(bonusId, 'bonusId', 'Must not be empty.');
    }
    if (xp <= 0) {
      throw ArgumentError.value(xp, 'xp', 'Must be greater than zero.');
    }
    return _recordXp(awardId: 'bonus:$bonusId', xp: xp);
  }

  static Future<int> _recordXp({
    required String awardId,
    required int xp,
  }) async {
    await load();
    if (_awardedAnswerIds.contains(awardId)) return totalXp.value;

    final nextXp = totalXp.value + xp;
    final nextAnswerIds = {..._awardedAnswerIds, awardId};
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(
      _storageKey,
      jsonEncode({
        'totalXp': nextXp,
        'awardedAnswerIds': nextAnswerIds.toList(),
      }),
    );
    if (!saved) {
      throw StateError('Experience progress could not be saved.');
    }

    _awardedAnswerIds.add(awardId);
    totalXp.value = nextXp;
    return nextXp;
  }
}
