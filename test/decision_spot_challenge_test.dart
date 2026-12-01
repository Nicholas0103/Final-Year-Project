import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:fyp_testing/System/threat_questions.dart';

void main() {
  test('Decision Spot bank contains 30 questions across six threat types', () {
    final questions = QuickSpotChallengeBank.questions;

    expect(questions, hasLength(30));
    expect(
      questions.map((question) => question.threatType).toSet(),
      containsAll({
        'Text-based scam',
        'Phishing scam link',
        'Password guessing attack',
        'Port scanning',
        'Device scanning',
        'DoS attack',
      }),
    );
    expect(
      questions.map((question) => question.threatType).toSet(),
      hasLength(6),
    );
    for (final threatType in {
      'Text-based scam',
      'Phishing scam link',
      'Password guessing attack',
      'Port scanning',
      'Device scanning',
      'DoS attack',
    }) {
      expect(
        questions.where((question) => question.threatType == threatType),
        hasLength(5),
        reason: threatType,
      );
    }
  });

  test(
    'every Decision Spot question has one answer at each feedback level',
    () {
      for (final question in QuickSpotChallengeBank.questions) {
        expect(question.choices, hasLength(3), reason: question.question);
        expect(
          question.choices.map((choice) => choice.level).toSet(),
          {
            QuickSpotAnswerLevel.correct,
            QuickSpotAnswerLevel.partial,
            QuickSpotAnswerLevel.incorrect,
          },
          reason: question.question,
        );
      }
    },
  );

  test('answer choices use similar lengths so length is not a giveaway', () {
    for (final question in QuickSpotChallengeBank.questions) {
      final lengths = question.choices.map((choice) => choice.text.length);
      expect(
        lengths.reduce((first, second) => first > second ? first : second) -
            lengths.reduce((first, second) => first < second ? first : second),
        lessThanOrEqualTo(32),
        reason: question.question,
      );
    }
  });

  test('sample senders use recognizable service names', () {
    final senders = QuickSpotChallengeBank.questions
        .map((question) => question.sender)
        .toSet();

    expect(senders, contains('Unknown number'));
    expect(senders, contains('Instagram Security'));
    expect(senders, contains('Google Drive'));
    expect(senders, contains('Google Cloud Storage'));
    expect(senders, contains('Shopee Rewards'));
  });

  test('swipe safety round has one scenario for each threat category', () {
    final cards = SwipeSafetyGameBank.cards;

    expect(cards, hasLength(6));
    expect(cards.map((card) => card.threatType).toSet(), {
      'Device scanning',
      'Port scanning',
      'Phishing scam link',
      'Text-based scam',
      'DoS attack',
      'Password guessing attack',
    });
    expect(cards.where((card) => !card.isSuspicious), hasLength(2));
    expect(cards.every((card) => card.message.isNotEmpty), isTrue);
    expect(cards.every((card) => card.recommendedAction.isNotEmpty), isTrue);
  });

  test('daily questions include one random threat from each tier in order', () {
    final firstSelection = QuickSpotChallengeBank.selectDailyQuestions(
      Random(14),
    );
    final secondSelection = QuickSpotChallengeBank.selectDailyQuestions(
      Random(27),
    );

    for (final selection in [firstSelection, secondSelection]) {
      expect(selection, hasLength(3));
      expect(
        selection
            .map(
              (index) => QuickSpotChallengeBank.tierForThreat(
                QuickSpotChallengeBank.questions[index].threatType,
              ),
            )
            .toList(),
        [1, 2, 3],
      );
    }
    expect(firstSelection, isNot(secondSelection));
  });

  test('answer choice order can be shuffled', () {
    final orders = List.generate(
      20,
      (index) => QuickSpotChallengeBank.randomChoiceOrder(Random(index)),
    );

    expect(orders.toSet(), hasLength(greaterThan(1)));
    for (final order in orders) {
      expect(order.toSet(), {0, 1, 2});
    }
  });

}
