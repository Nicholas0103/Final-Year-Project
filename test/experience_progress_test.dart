import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:fyp_testing/System/experience_progress.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('awards experience once per answer and advances levels', () async {
    SharedPreferences.setMockInitialValues({});

    await ExperienceProgress.recordAnswer(
      answerId: 'daily:one',
      result: ExperienceAnswerResult.correct,
    );
    await ExperienceProgress.recordAnswer(
      answerId: 'daily:one',
      result: ExperienceAnswerResult.incorrect,
    );
    await ExperienceProgress.recordAnswer(
      answerId: 'daily:two',
      result: ExperienceAnswerResult.incorrect,
    );
    await ExperienceProgress.recordAnswer(
      answerId: 'daily:partial',
      result: ExperienceAnswerResult.partial,
    );
    for (var index = 0; index < 9; index++) {
      await ExperienceProgress.recordAnswer(
        answerId: 'daily:correct:$index',
        result: ExperienceAnswerResult.correct,
      );
    }

    expect(ExperienceProgress.totalXp.value, 1060);
    expect(ExperienceProgress.levelForXp(999), 1);
    expect(ExperienceProgress.levelForXp(1000), 2);

    final preferences = await SharedPreferences.getInstance();
    final saved = jsonDecode(
      preferences.getString('learning_experience_v1')!,
    ) as Map<String, dynamic>;
    expect(saved['totalXp'], 1060);
    expect(saved['awardedAnswerIds'], hasLength(12));
  });
}
