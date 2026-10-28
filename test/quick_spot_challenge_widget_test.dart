import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fyp_testing/badge_progress.dart';
import 'package:fyp_testing/learn_page.dart';
import 'package:fyp_testing/threat_questions.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  final recordedProgress = <String, int>{};

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    recordedProgress.clear();
    BadgeProgress.testRecorder = (field) async {
      recordedProgress.update(field, (value) => value + 1, ifAbsent: () => 1);
    };
  });

  tearDown(() {
    BadgeProgress.testRecorder = null;
  });

  testWidgets('daily challenge completes once and replay does not reset it', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: LearnPage())),
    );
    await tester.pumpAndSettle();

    final preferences = await SharedPreferences.getInstance();
    var saved =
        jsonDecode(preferences.getString('quick_spot_daily_state_v2')!)
            as Map<String, dynamic>;
    final indices = (saved['indices'] as List).cast<int>();
    final choiceOrders = (saved['choiceOrders'] as List)
        .map((order) => (order as List).cast<int>())
        .toList();
    expect(
      indices
          .map(
            (index) => QuickSpotChallengeBank.tierForThreat(
              QuickSpotChallengeBank.questions[index].threatType,
            ),
          )
          .toList(),
      [1, 2, 3],
    );

    for (var index = 0; index < 3; index++) {
      expect(find.text('${index + 1} of 3'), findsOneWidget);
      final question = QuickSpotChallengeBank.questions[indices[index]];
      final displayedChoices = choiceOrders[index]
          .map((choiceIndex) => question.choices[choiceIndex])
          .toList();
      final correctChoice = find.text(
        displayedChoices
            .firstWhere(
              (choice) => choice.level == QuickSpotAnswerLevel.correct,
            )
            .text,
      );
      expect(correctChoice, findsOneWidget, reason: question.question);
      await tester.scrollUntilVisible(
        correctChoice,
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(correctChoice);
      await tester.pumpAndSettle();
      expect(find.text('Your answer is:'), findsOneWidget);
      expect(find.text('Correct answer'), findsOneWidget);
      expect(find.byIcon(Icons.check_circle_rounded), findsWidgets);

      final nextLabel = index == 2
          ? "Finish today's challenge"
          : 'Next question';
      final nextButton = find.text(nextLabel);
      await tester.scrollUntilVisible(
        nextButton,
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(nextButton);
      await tester.pumpAndSettle();
    }

    expect(
      find.textContaining("You've finished today's Quick Spot Challenge"),
      findsOneWidget,
    );
    saved =
        jsonDecode(preferences.getString('quick_spot_daily_state_v2')!)
            as Map<String, dynamic>;
    expect(saved['completed'], isTrue);
    expect(saved['currentIndex'], 3);
    expect((saved['answers'] as List).whereType<int>(), hasLength(3));
    expect(recordedProgress['quickSpotDailyCompletions'], 1);

    final repeatButton = find.text("Repeat today's questions");
    await tester.scrollUntilVisible(
      repeatButton,
      100,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(repeatButton);
    await tester.pumpAndSettle();
    expect(find.text('1 of 3'), findsOneWidget);

    for (var index = 0; index < 3; index++) {
      final reviewQuestion = QuickSpotChallengeBank.questions[indices[index]];
      final displayedReviewChoices = choiceOrders[index]
          .map((choiceIndex) => reviewQuestion.choices[choiceIndex])
          .toList();
      final reviewChoice = find.text(
        displayedReviewChoices
            .firstWhere(
              (choice) => choice.level == QuickSpotAnswerLevel.incorrect,
            )
            .text,
      );
      await tester.scrollUntilVisible(
        reviewChoice,
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(reviewChoice);
      await tester.pumpAndSettle();
      expect(find.text('Your answer is:'), findsOneWidget);
      expect(find.text('Incorrect answer'), findsOneWidget);
      expect(find.byIcon(Icons.cancel_rounded), findsWidgets);

      final nextLabel = index == 2 ? 'Finish review' : 'Next question';
      final nextButton = find.text(nextLabel);
      await tester.scrollUntilVisible(
        nextButton,
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.tap(nextButton);
      await tester.pumpAndSettle();
    }

    saved =
        jsonDecode(preferences.getString('quick_spot_daily_state_v2')!)
            as Map<String, dynamic>;
    expect(saved['completed'], isTrue);
    expect(saved['currentIndex'], 3);
    expect((saved['answers'] as List).whereType<int>(), hasLength(3));
    expect(recordedProgress['quickSpotReviewCompletions'], 1);
  });

  testWidgets('completed challenge remains complete after rebuilding', (
    tester,
  ) async {
    final today = DateTime.now();
    final random = Random(31);
    final indices = QuickSpotChallengeBank.selectDailyQuestions(random);
    final choiceOrders = List.generate(
      3,
      (_) => QuickSpotChallengeBank.randomChoiceOrder(random),
    );
    SharedPreferences.setMockInitialValues({
      'quick_spot_daily_state_v2': jsonEncode({
        'date': today.toIso8601String().substring(0, 10),
        'indices': indices,
        'choiceOrders': choiceOrders,
        'answers': [0, 0, 0],
        'currentIndex': 3,
        'completed': true,
      }),
    });

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: LearnPage(key: ValueKey('first'))),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('You did it!'), findsOneWidget);

    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(body: LearnPage(key: ValueKey('rebuilt'))),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text("Repeat today's questions"), findsOneWidget);
  });

  testWidgets('loads saved challenge state without answer order safely', (
    tester,
  ) async {
    final today = DateTime.now();
    final indices = QuickSpotChallengeBank.selectDailyQuestions(Random(42));
    SharedPreferences.setMockInitialValues({
      'quick_spot_daily_state_v2': jsonEncode({
        'date': today.toIso8601String().substring(0, 10),
        'indices': indices,
        'answers': [null, null, null],
        'currentIndex': 0,
        'completed': false,
      }),
    });

    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: LearnPage())),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('1 of 3'), findsOneWidget);
    final question = QuickSpotChallengeBank.questions[indices.first];
    for (final choice in question.choices) {
      expect(find.text(choice.text), findsOneWidget);
    }
  });
}
