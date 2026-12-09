import 'package:fyp_testing/generated/l10n.dart';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'experience_progress.dart';

enum KnowledgeActivity { swipeGame, quickSpot, quickLearning }

@immutable
class KnowledgeAnswerStats {
  const KnowledgeAnswerStats({
    this.correct = 0,
    this.partial = 0,
    this.incorrect = 0,
  });

  final int correct;
  final int partial;
  final int incorrect;

  int get total => correct + partial + incorrect;

  double get accuracy => total == 0 ? 0 : (correct + partial / 2) / total;

  double percentage({bool includePartialCredit = false}) {
    final progress = (total / 200).clamp(0.0, 1.0);
    final k = 100 * (1 - progress);
    final creditedAnswers =
        correct + (includePartialCredit ? partial * 0.5 : 0);
    final denominator = total + k;
    if (denominator <= 0) return 0;
    return (creditedAnswers / denominator * 100).clamp(0.0, 100.0).toDouble();
  }
}

@immutable
class KnowledgeProgressSnapshot {
  const KnowledgeProgressSnapshot({
    required this.swipeGame,
    required this.quickSpot,
    required this.quickLearning,
  });

  final KnowledgeAnswerStats swipeGame;
  final KnowledgeAnswerStats quickSpot;
  final KnowledgeAnswerStats quickLearning;

  int score({
    required int learnedLessons,
    required int totalLessons,
    required int level,
  }) {
    final lessonPercentage = totalLessons <= 0
        ? 0.0
        : (learnedLessons / totalLessons).clamp(0.0, 1.0) * 100;
    final levelPercentage = level.clamp(0, 100).toDouble();
    final overallPercentage =
        (lessonPercentage +
            swipeGame.percentage() +
            quickSpot.percentage(includePartialCredit: true) +
            quickLearning.percentage() +
            levelPercentage) /
        5;
    return overallPercentage.round().clamp(0, 100).toInt();
  }
}

@immutable
class KnowledgeRankBand {
  const KnowledgeRankBand({
    required this.number,
    required this.name,
    required this.fullName,
    required this.description,
    required this.minimumPercentage,
    required this.maximumPercentage,
    this.secondSublevelStart,
    this.thirdSublevelStart,
  });

  final int number;
  final String name;
  final String fullName;
  final String description;
  final int minimumPercentage;
  final int maximumPercentage;
  final int? secondSublevelStart;
  final int? thirdSublevelStart;

  bool get hasSublevels => secondSublevelStart != null;

  String get percentageRange => '$minimumPercentage-$maximumPercentage%';

  String get sublevelRanges {
    final secondStart = secondSublevelStart;
    final thirdStart = thirdSublevelStart;
    if (secondStart == null || thirdStart == null) return percentageRange;
    return 'I: $minimumPercentage-${secondStart - 1}%, '
        'II: $secondStart-${thirdStart - 1}%, '
        'III: $thirdStart-$maximumPercentage%';
  }
}

@immutable
class KnowledgeRank {
  const KnowledgeRank({
    required this.band,
    required this.minimumPercentage,
    required this.nextThreshold,
    this.sublevel,
  });

  final KnowledgeRankBand band;
  final int minimumPercentage;
  final int? nextThreshold;
  final String? sublevel;

  int get number => band.number;
  String get name => band.name;
  String get fullName => band.fullName;
  String get displayName => sublevel == null ? name : '$name $sublevel';
  String get description => band.description;

  double progressToNext(int score) {
    final threshold = nextThreshold;
    if (threshold == null) return 1;
    return ((score - minimumPercentage) / (threshold - minimumPercentage))
        .clamp(0.0, 1.0)
        .toDouble();
  }

  KnowledgeRank? get nextRank =>
      nextThreshold == null ? null : fromPercentage(nextThreshold!);

  static dynamic get bands => <KnowledgeRankBand>[
    KnowledgeRankBand(
      number: 1,
      name: 'Rookie',
      fullName: S.current.digitalRookie,
      description:
          '${S.current.youAreStartingToRecognize} ${S.current.practiceCheckingDetailsBeforeYou}',
      minimumPercentage: 0,
      maximumPercentage: 19,
      secondSublevelStart: 7,
      thirdSublevelStart: 13,
    ),
    KnowledgeRankBand(
      number: 2,
      name: 'Scout',
      fullName: S.current.cyberScout,
      description:
          '${S.current.youCanSpotFamiliarWarning} to separate safe from suspicious activity.',
      minimumPercentage: 20,
      maximumPercentage: 34,
      secondSublevelStart: 25,
      thirdSublevelStart: 30,
    ),
    KnowledgeRankBand(
      number: 3,
      name: 'Hunter',
      fullName: S.current.threatHunter,
      description:
          '${S.current.youIdentifyManyThreatsAnd} careful decisions.',
      minimumPercentage: 35,
      maximumPercentage: 49,
      secondSublevelStart: 40,
      thirdSublevelStart: 45,
    ),
    KnowledgeRankBand(
      number: 4,
      name: 'Guardian',
      fullName: S.current.firewallGuardian,
      description:
          '${S.current.youRecognizeOnlineRisksAnd} responses with growing confidence.',
      minimumPercentage: 50,
      maximumPercentage: 69,
      secondSublevelStart: 57,
      thirdSublevelStart: 63,
    ),
    KnowledgeRankBand(
      number: 5,
      name: 'Sentinel',
      fullName: S.current.shadowSentinel,
      description:
          '${S.current.youConsistentlyNoticeSubtleThreats} well-informed security decisions.',
      minimumPercentage: 70,
      maximumPercentage: 89,
      secondSublevelStart: 77,
      thirdSublevelStart: 83,
    ),
    KnowledgeRankBand(
      number: 6,
      name: S.current.apexMaster,
      fullName: S.current.apexCyberMaster,
      description:
          '${S.current.youShowExceptionalThreatAwareness} assess signals before acting.',
      minimumPercentage: 90,
      maximumPercentage: 100,
    ),
  ];

  static KnowledgeRank fromPercentage(int value) {
    final percentage = value.clamp(0, 100).toInt();
    final band = bands.firstWhere(
      (candidate) => percentage <= candidate.maximumPercentage,
    );
    final secondStart = band.secondSublevelStart;
    final thirdStart = band.thirdSublevelStart;
    if (secondStart == null || thirdStart == null) {
      return KnowledgeRank(
        band: band,
        minimumPercentage: band.minimumPercentage,
        nextThreshold: null,
      );
    }

    final sublevel = percentage >= thirdStart
        ? 'III'
        : percentage >= secondStart
        ? 'II'
        : 'I';
    final minimumPercentage = switch (sublevel) {
      'III' => thirdStart,
      'II' => secondStart,
      _ => band.minimumPercentage,
    };
    final nextThreshold = switch (sublevel) {
      'III' => bands[band.number].minimumPercentage,
      'II' => thirdStart,
      _ => secondStart,
    };
    return KnowledgeRank(
      band: band,
      minimumPercentage: minimumPercentage,
      nextThreshold: nextThreshold,
      sublevel: sublevel,
    );
  }
}

const learnedThreatLessonsStorageKey = 'learned_threat_lessons_v1';

class KnowledgeProgress {
  static const _storageKey = 'knowledge_assessment_progress_v1';

  static final ValueNotifier<int> revision = ValueNotifier<int>(0);

  static Future<KnowledgeProgressSnapshot> load() async {
    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getString(_storageKey);
    if (saved == null) return _emptySnapshot();

    final decoded = jsonDecode(saved);
    if (decoded is! Map<String, dynamic> || decoded['answers'] is! List) {
      throw FormatException(
        S.current.savedKnowledgeAssessmentProgressIs,
      );
    }

    final answers = decoded['answers'] as List;
    final ids = <String>{};
    final counts = {
      for (final activity in KnowledgeActivity.values)
        activity: _MutableAnswerCounts(),
    };
    for (final answer in answers) {
      if (answer is! Map<String, dynamic> ||
          answer['id'] is! String ||
          answer['activity'] is! String ||
          answer['result'] is! String) {
        throw FormatException(
          S.current.savedKnowledgeAssessmentProgressIs,
        );
      }

      final id = answer['id'] as String;
      final activity = _activityFromName(answer['activity'] as String);
      final result = answer['result'] as String;
      final activityCounts = counts[activity]!;
      if (id.isEmpty ||
          !ids.add(id) ||
          !const {'correct', 'partial', 'incorrect'}.contains(result)) {
        throw FormatException(
          S.current.savedKnowledgeAssessmentProgressIs,
        );
      }
      activityCounts.add(result);
    }

    return KnowledgeProgressSnapshot(
      swipeGame: counts[KnowledgeActivity.swipeGame]!.toStats(),
      quickSpot: counts[KnowledgeActivity.quickSpot]!.toStats(),
      quickLearning: counts[KnowledgeActivity.quickLearning]!.toStats(),
    );
  }

  static Future<Set<String>> loadLearnedLessonIds() async {
    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getString(learnedThreatLessonsStorageKey);
    if (saved == null) return {};

    final decoded = jsonDecode(saved);
    if (decoded is! List || decoded.any((value) => value is! String)) {
      throw FormatException(S.current.savedThreatLibraryProgressIs);
    }
    return decoded.cast<String>().toSet();
  }

  static Future<void> saveLearnedLessonIds(Set<String> ids) async {
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(
      learnedThreatLessonsStorageKey,
      jsonEncode(ids.toList()),
    );
    if (!saved) {
      throw StateError(S.current.threatLibraryProgressCouldNot);
    }
    revision.value++;
  }

  static Future<void> recordAnswer({
    required KnowledgeActivity activity,
    required String answerId,
    required ExperienceAnswerResult result,
  }) async {
    if (answerId.trim().isEmpty) {
      throw ArgumentError.value(answerId, 'answerId', S.current.mustNotBeEmpty);
    }

    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getString(_storageKey);
    final answers = <Map<String, String>>[];
    if (saved != null) {
      final decoded = jsonDecode(saved);
      if (decoded is! Map<String, dynamic> || decoded['answers'] is! List) {
        throw FormatException(
          S.current.savedKnowledgeAssessmentProgressIs,
        );
      }
      for (final answer in decoded['answers'] as List) {
        if (answer is! Map<String, dynamic> ||
            answer['id'] is! String ||
            answer['activity'] is! String ||
            answer['result'] is! String) {
          throw FormatException(
            S.current.savedKnowledgeAssessmentProgressIs,
          );
        }
        answers.add({
          'id': answer['id'] as String,
          'activity': answer['activity'] as String,
          'result': answer['result'] as String,
        });
      }
    }

    if (answers.any((answer) => answer['id'] == answerId)) return;
    answers.add({
      'id': answerId,
      'activity': activity.name,
      'result': _resultName(result),
    });
    final didSave = await preferences.setString(
      _storageKey,
      jsonEncode({'answers': answers}),
    );
    if (!didSave) {
      throw StateError(S.current.knowledgeAssessmentProgressCouldNot);
    }
    revision.value++;
  }

  static KnowledgeProgressSnapshot _emptySnapshot() =>
      const KnowledgeProgressSnapshot(
        swipeGame: KnowledgeAnswerStats(),
        quickSpot: KnowledgeAnswerStats(),
        quickLearning: KnowledgeAnswerStats(),
      );

  static KnowledgeActivity _activityFromName(String name) {
    for (final activity in KnowledgeActivity.values) {
      if (activity.name == name) return activity;
    }
    throw FormatException(
      S.current.savedKnowledgeAssessmentProgressIs,
    );
  }

  static String _resultName(ExperienceAnswerResult result) => switch (result) {
    ExperienceAnswerResult.correct => 'correct',
    ExperienceAnswerResult.partial => 'partial',
    ExperienceAnswerResult.incorrect => 'incorrect',
  };
}

class _MutableAnswerCounts {
  int correct = 0;
  int partial = 0;
  int incorrect = 0;

  void add(String result) {
    switch (result) {
      case 'correct':
        correct++;
        break;
      case 'partial':
        partial++;
        break;
      case 'incorrect':
        incorrect++;
        break;
    }
  }

  KnowledgeAnswerStats toStats() => KnowledgeAnswerStats(
    correct: correct,
    partial: partial,
    incorrect: incorrect,
  );
}
