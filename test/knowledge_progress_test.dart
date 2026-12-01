import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:fyp_testing/System/experience_progress.dart';
import 'package:fyp_testing/System/knowledge_progress.dart';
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
      expect(progress.score(learnedLessons: 3, totalLessons: 6, level: 4), 11);

      final preferences = await SharedPreferences.getInstance();
      final saved =
          jsonDecode(preferences.getString('knowledge_assessment_progress_v1')!)
              as Map<String, dynamic>;
      expect(saved['answers'], hasLength(4));
    },
  );

  test('applies the 200-answer adjustment to activity percentages', () {
    expect(
      KnowledgeAnswerStats(correct: 1).percentage(),
      closeTo(1 / 100.5 * 100, 0.000001),
    );
    expect(
      KnowledgeAnswerStats(correct: 100).percentage(),
      closeTo(100 / 150 * 100, 0.000001),
    );
    expect(KnowledgeAnswerStats(correct: 200).percentage(), 100);
    expect(KnowledgeAnswerStats(correct: 250).percentage(), 100);
  });

  test('counts partial credit only for Decision Spot Challenge', () {
    const stats = KnowledgeAnswerStats(correct: 1, partial: 1);

    expect(
      stats.percentage(includePartialCredit: true),
      closeTo(1.5 / 101 * 100, 0.000001),
    );
    expect(stats.percentage(), closeTo(1 / 101 * 100, 0.000001));
  });

  test('uses five equal score parts and caps experience at level 100', () {
    const emptyProgress = KnowledgeProgressSnapshot(
      swipeGame: KnowledgeAnswerStats(),
      quickSpot: KnowledgeAnswerStats(),
      quickLearning: KnowledgeAnswerStats(),
    );

    expect(
      emptyProgress.score(learnedLessons: 1, totalLessons: 1, level: 0),
      20,
    );
    expect(
      emptyProgress.score(learnedLessons: 0, totalLessons: 0, level: 100),
      20,
    );
    expect(
      emptyProgress.score(learnedLessons: 0, totalLessons: 0, level: 200),
      20,
    );
  });

  test('assigns the specified rank and sublevel percentage ranges', () {
    const ranges = {
      0: 'Rookie I',
      6: 'Rookie I',
      7: 'Rookie II',
      12: 'Rookie II',
      13: 'Rookie III',
      19: 'Rookie III',
      20: 'Scout I',
      24: 'Scout I',
      25: 'Scout II',
      29: 'Scout II',
      30: 'Scout III',
      34: 'Scout III',
      35: 'Hunter I',
      39: 'Hunter I',
      40: 'Hunter II',
      44: 'Hunter II',
      45: 'Hunter III',
      49: 'Hunter III',
      50: 'Guardian I',
      56: 'Guardian I',
      57: 'Guardian II',
      62: 'Guardian II',
      63: 'Guardian III',
      69: 'Guardian III',
      70: 'Sentinel I',
      76: 'Sentinel I',
      77: 'Sentinel II',
      82: 'Sentinel II',
      83: 'Sentinel III',
      89: 'Sentinel III',
      90: 'Apex Master',
      100: 'Apex Master',
    };

    for (final entry in ranges.entries) {
      expect(
        KnowledgeRank.fromPercentage(entry.key).displayName,
        entry.value,
        reason: 'Unexpected rank at ${entry.key}%',
      );
    }

    expect(
      KnowledgeRank.fromPercentage(100).fullName,
      'Apex Cyber Master',
    );
    expect(KnowledgeRank.fromPercentage(13).fullName, 'Digital Rookie');
  });
}
