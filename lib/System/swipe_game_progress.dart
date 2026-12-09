import 'package:fyp_testing/generated/l10n.dart';
import 'package:firebase_database/firebase_database.dart';

class SwipeGameProgress {
  static final DatabaseReference _progressRef = FirebaseDatabase.instance.ref(
    'app_stats/swipe_game',
  );

  static Future<void> recordAnswer({required bool correct}) async {
    final field = correct ? 'correctAnswers' : 'incorrectAnswers';
    final result = await _progressRef.child(field).runTransaction((
      currentData,
    ) {
      final currentValue = currentData is num
          ? currentData.toInt()
          : int.tryParse(currentData?.toString() ?? '') ?? 0;
      return Transaction.success(currentValue + 1);
    });
    if (!result.committed) {
      throw StateError(S.current.theSwipeGameAnswerWas);
    }
  }
}
