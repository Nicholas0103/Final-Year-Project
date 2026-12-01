import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:fyp_testing/System/threat_questions.dart';

void main() {
  test('Quick Test shuffles options and preserves the correct answer', () {
    final originalQuestion = QuizQuestion(
      question: 'Which option is correct?',
      options: ['Correct', 'Wrong one', 'Wrong two'],
      correctIndex: 0,
      explanation: 'Explanation',
    );
    final education = ThreatEducationData(
      categoryTitle: 'Test',
      overview: 'Test overview',
      questions: [originalQuestion],
    );
    final shuffledQuestions = List.generate(
      30,
      (seed) => education.getRandomQuestion(Random(seed)),
    );

    expect(
      shuffledQuestions.map((question) => question.correctIndex).toSet(),
      {0, 1, 2},
    );
    for (final question in shuffledQuestions) {
      expect(question.options.toSet(), originalQuestion.options.toSet());
      expect(question.options[question.correctIndex], 'Correct');
    }
    expect(originalQuestion.options, ['Correct', 'Wrong one', 'Wrong two']);
  });
}
