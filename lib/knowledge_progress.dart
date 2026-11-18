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
    final activityAccuracy =
        (swipeGame.accuracy + quickSpot.accuracy + quickLearning.accuracy) / 3;
    final lessonProgress = totalLessons <= 0
        ? 0.0
        : (learnedLessons / totalLessons).clamp(0.0, 1.0);
    final levelProgress = ((level - 1) / 9).clamp(0.0, 1.0);
    return (activityAccuracy * 70 + lessonProgress * 20 + levelProgress * 10)
        .round()
        .clamp(0, 100);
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
      throw const FormatException(
        'Saved knowledge assessment progress is invalid.',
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
        throw const FormatException(
          'Saved knowledge assessment progress is invalid.',
        );
      }

      final id = answer['id'] as String;
      final activity = _activityFromName(answer['activity'] as String);
      final result = answer['result'] as String;
      final activityCounts = counts[activity]!;
      if (id.isEmpty ||
          !ids.add(id) ||
          !const {'correct', 'partial', 'incorrect'}.contains(result)) {
        throw const FormatException(
          'Saved knowledge assessment progress is invalid.',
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
      throw const FormatException('Saved threat lesson progress is invalid.');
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
      throw StateError('Threat lesson progress could not be saved.');
    }
    revision.value++;
  }

  static Future<void> recordAnswer({
    required KnowledgeActivity activity,
    required String answerId,
    required ExperienceAnswerResult result,
  }) async {
    if (answerId.trim().isEmpty) {
      throw ArgumentError.value(answerId, 'answerId', 'Must not be empty.');
    }

    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getString(_storageKey);
    final answers = <Map<String, String>>[];
    if (saved != null) {
      final decoded = jsonDecode(saved);
      if (decoded is! Map<String, dynamic> || decoded['answers'] is! List) {
        throw const FormatException(
          'Saved knowledge assessment progress is invalid.',
        );
      }
      for (final answer in decoded['answers'] as List) {
        if (answer is! Map<String, dynamic> ||
            answer['id'] is! String ||
            answer['activity'] is! String ||
            answer['result'] is! String) {
          throw const FormatException(
            'Saved knowledge assessment progress is invalid.',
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
      throw StateError('Knowledge assessment progress could not be saved.');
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
    throw const FormatException(
      'Saved knowledge assessment progress is invalid.',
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
