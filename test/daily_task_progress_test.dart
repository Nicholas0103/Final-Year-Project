import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:fyp_testing/System/daily_task_progress.dart';
import 'package:fyp_testing/System/experience_progress.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('awards the daily bonus once after both tasks are completed', () async {
    SharedPreferences.setMockInitialValues({});

    await DailyTaskProgress.load();
    await DailyTaskProgress.completeQuickSpotChallenge();
    expect(DailyTaskProgress.status.value.completedTaskCount, 1);
    expect(DailyTaskProgress.status.value.bonusAwarded, isFalse);
    expect(ExperienceProgress.totalXp.value, 0);

    await DailyTaskProgress.completeSwipeGame();
    expect(DailyTaskProgress.status.value.allTasksCompleted, isTrue);
    expect(DailyTaskProgress.status.value.bonusAwarded, isTrue);
    expect(ExperienceProgress.totalXp.value, DailyTaskProgress.dailyBonusXp);

    await DailyTaskProgress.completeSwipeGame();
    await DailyTaskProgress.retryBonus();
    expect(ExperienceProgress.totalXp.value, DailyTaskProgress.dailyBonusXp);

    final preferences = await SharedPreferences.getInstance();
    final saved =
        jsonDecode(preferences.getString('daily_task_progress_v1')!)
            as Map<String, dynamic>;
    expect(saved['swipeGameCompleted'], isTrue);
    expect(saved['quickSpotCompleted'], isTrue);
    expect(saved['bonusAwarded'], isTrue);
  });
}
