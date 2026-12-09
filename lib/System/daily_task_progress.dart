import 'package:fyp_testing/generated/l10n.dart';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'experience_progress.dart';

@immutable
class DailyTaskStatus {
  const DailyTaskStatus({
    required this.date,
    required this.swipeGameCompleted,
    required this.quickSpotCompleted,
    required this.bonusAwarded,
  });

  factory DailyTaskStatus.empty(String date) => DailyTaskStatus(
    date: date,
    swipeGameCompleted: false,
    quickSpotCompleted: false,
    bonusAwarded: false,
  );

  final String date;
  final bool swipeGameCompleted;
  final bool quickSpotCompleted;
  final bool bonusAwarded;

  int get completedTaskCount =>
      (swipeGameCompleted ? 1 : 0) + (quickSpotCompleted ? 1 : 0);

  bool get allTasksCompleted => swipeGameCompleted && quickSpotCompleted;
}

class DailyTaskProgress {
  static const dailyBonusXp = 500;
  static const _storageKey = 'daily_task_progress_v1';

  static final ValueNotifier<DailyTaskStatus> status =
      ValueNotifier<DailyTaskStatus>(
        DailyTaskStatus.empty(dateKey(DateTime.now())),
      );
  static String _loadedDate = '';
  static Future<void>? _loadFuture;

  static String dateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  static Future<void> load() {
    final today = dateKey(DateTime.now());
    if (_loadedDate == today && _loadFuture != null) return _loadFuture!;

    _loadedDate = today;
    final future = _readSavedStatus(today).catchError((
      Object error,
      StackTrace stackTrace,
    ) {
      if (_loadedDate == today) _loadFuture = null;
      Error.throwWithStackTrace(error, stackTrace);
    });
    _loadFuture = future;
    return future;
  }

  static Future<void> _readSavedStatus(String today) async {
    final preferences = await SharedPreferences.getInstance();
    final rawValue = preferences.getString(_storageKey);
    if (rawValue == null) {
      status.value = DailyTaskStatus.empty(today);
      return;
    }

    final decoded = jsonDecode(rawValue);
    if (decoded is! Map<String, dynamic>) {
      throw FormatException(S.current.savedDailyTaskProgressIs);
    }
    if (decoded['date'] != today) {
      status.value = DailyTaskStatus.empty(today);
      return;
    }

    final swipeGameCompleted = decoded['swipeGameCompleted'];
    final quickSpotCompleted = decoded['quickSpotCompleted'];
    final bonusAwarded = decoded['bonusAwarded'];
    if (swipeGameCompleted is! bool ||
        quickSpotCompleted is! bool ||
        bonusAwarded is! bool ||
        (bonusAwarded &&
            !(swipeGameCompleted && quickSpotCompleted))) {
      throw FormatException(S.current.savedDailyTaskProgressIs);
    }

    status.value = DailyTaskStatus(
      date: today,
      swipeGameCompleted: swipeGameCompleted,
      quickSpotCompleted: quickSpotCompleted,
      bonusAwarded: bonusAwarded,
    );
    await _awardBonusIfReady();
  }

  static Future<void> completeSwipeGame() =>
      _markCompleted(swipeGame: true);

  static Future<void> completeQuickSpotChallenge() =>
      _markCompleted(swipeGame: false);

  static Future<void> _markCompleted({required bool swipeGame}) async {
    await load();
    final today = dateKey(DateTime.now());
    if (status.value.date != today) await load();

    final current = status.value;
    if ((swipeGame && current.swipeGameCompleted) ||
        (!swipeGame && current.quickSpotCompleted)) {
      await _awardBonusIfReady();
      return;
    }

    final next = DailyTaskStatus(
      date: today,
      swipeGameCompleted: current.swipeGameCompleted || swipeGame,
      quickSpotCompleted: current.quickSpotCompleted || !swipeGame,
      bonusAwarded: current.bonusAwarded,
    );
    await _saveStatus(next);
    status.value = next;
    await _awardBonusIfReady();
  }

  static Future<void> retryBonus() async {
    await load();
    await _awardBonusIfReady();
  }

  static Future<void> _awardBonusIfReady() async {
    final current = status.value;
    if (!current.allTasksCompleted || current.bonusAwarded) return;

    await ExperienceProgress.recordBonusXp(
      bonusId: current.date,
      xp: dailyBonusXp,
    );
    final awarded = DailyTaskStatus(
      date: current.date,
      swipeGameCompleted: current.swipeGameCompleted,
      quickSpotCompleted: current.quickSpotCompleted,
      bonusAwarded: true,
    );
    await _saveStatus(awarded);
    status.value = awarded;
  }

  static Future<void> _saveStatus(DailyTaskStatus value) async {
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(
      _storageKey,
      jsonEncode({
        'date': value.date,
        'swipeGameCompleted': value.swipeGameCompleted,
        'quickSpotCompleted': value.quickSpotCompleted,
        'bonusAwarded': value.bonusAwarded,
      }),
    );
    if (!saved) {
      throw StateError(S.current.dailyTaskProgressCouldNot);
    }
  }
}
