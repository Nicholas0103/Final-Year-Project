import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:fyp_testing/experience_progress.dart';
import 'package:fyp_testing/knowledge_progress.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test(
    'tracks each activity once and gives partial answers half credit',
    () async {
      await KnowledgeProgress.recordAnswer(
        activity: KnowledgeActivity.quickSpot,
        answerId: 'quickspot:one',
        result: ExperienceAnswerResult.correct,
      );
      await KnowledgeProgress.recordAnswer(
        activity: KnowledgeActivity.quickSpot,
        answerId: 'quickspot:one',
        result: ExperienceAnswerResult.incorrect,
      );
      await KnowledgeProgress.recordAnswer(
        activity: KnowledgeActivity.quickSpot,
        answerId: 'quickspot:two',
        result: ExperienceAnswerResult.partial,
      );
      await KnowledgeProgress.recordAnswer(
        activity: KnowledgeActivity.quickSpot,
        answerId: 'quickspot:three',
        result: ExperienceAnswerResult.incorrect,
      );
      await KnowledgeProgress.recordAnswer(
        activity: KnowledgeActivity.swipeGame,
        answerId: 'swipe:one',
        result: ExperienceAnswerResult.correct,
      );

      final progress = await KnowledgeProgress.load();
      expect(progress.quickSpot.correct, 1);
      expect(progress.quickSpot.partial, 1);
      expect(progress.quickSpot.incorrect, 1);
      expect(progress.quickSpot.accuracy, 0.5);
      expect(progress.swipeGame.accuracy, 1);
      expect(progress.quickLearning.total, 0);
      expect(progress.score(learnedLessons: 3, totalLessons: 6, level: 4), 48);

      final preferences = await SharedPreferences.getInstance();
      final saved =
          jsonDecode(preferences.getString('knowledge_assessment_progress_v1')!)
              as Map<String, dynamic>;
      expect(saved['answers'], hasLength(4));
    },
  );
}
