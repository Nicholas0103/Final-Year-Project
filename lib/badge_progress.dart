import 'package:flutter/foundation.dart';
import 'package:firebase_database/firebase_database.dart';

class BadgeProgress {
  @visibleForTesting
  static Future<void> Function(String field)? testRecorder;

  static final DatabaseReference _progressRef = FirebaseDatabase.instance.ref(
    'app_stats/badges',
  );

  static Future<void> recordIpAction({required bool blocked}) {
    return _increment(blocked ? 'blockActions' : 'unblockActions');
  }

  static Future<void> recordQuizAnswer() {
    return _increment('quizAnswers');
  }

  static Future<void> recordQuickSpotDailyCompletion(String date) async {
    final recorder = testRecorder;
    if (recorder != null) {
      await recorder('quickSpotDailyCompletions');
      return;
    }
    await _progressRef
        .child('quickSpotDailyCompletions')
        .child(date)
        .set(true);
  }

  static Future<void> recordQuickSpotReviewCompletion(String completionId) async {
    final recorder = testRecorder;
    if (recorder != null) {
      await recorder('quickSpotReviewCompletions');
      return;
    }
    await _progressRef
        .child('quickSpotReviewCompletions')
        .child(completionId)
        .set(true);
  }

  static Future<void> _increment(String field) async {
    final recorder = testRecorder;
    if (recorder != null) {
      await recorder(field);
      return;
    }
    await _progressRef.child(field).runTransaction((currentData) {
      final currentValue = currentData is num
          ? currentData.toInt()
          : int.tryParse(currentData?.toString() ?? '') ?? 0;
      return Transaction.success(currentValue + 1);
    });
  }
}
