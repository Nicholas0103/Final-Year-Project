import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fyp_testing/Pages/learn_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpUi(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('learn page opens bilingual scam signal practice', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: LearnPage())),
    );
    await _pumpUi(tester);

    final launcher = find.text('Scam Signal Lab');
    await tester.ensureVisible(launcher);
    await tester.tap(launcher);
    await _pumpUi(tester);

    expect(find.text('Scenario 1 of 5'), findsOneWidget);
    expect(find.textContaining('does not use a live AI model'), findsOneWidget);
    expect(
      find.textContaining('BANK: Unusual activity detected'),
      findsOneWidget,
    );

    await tester.tap(find.text('Scam or suspicious'));
    await _pumpUi(tester);
    expect(find.text('Good call!'), findsOneWidget);
    expect(find.text('Next scenario'), findsOneWidget);

    final nextScenario = find.text('Next scenario');
    await tester.ensureVisible(nextScenario);
    await tester.tap(nextScenario);
    await _pumpUi(tester);
    await tester.tap(find.text('BM'));
    await _pumpUi(tester);

    expect(find.text('Senario 2 daripada 5'), findsOneWidget);
    expect(find.textContaining('Kerja pelajar dari rumah'), findsOneWidget);
    expect(find.text('Penipuan atau mencurigakan'), findsOneWidget);
  });

  testWidgets('practice scores answers and can be replayed', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: LearnPage())),
    );
    await _pumpUi(tester);

    final launcher = find.text('Scam Signal Lab');
    await tester.ensureVisible(launcher);
    await tester.tap(launcher);
    await _pumpUi(tester);

    for (var index = 0; index < 5; index++) {
      final answerButton = find.byKey(
        ValueKey(
          index == 4 ? 'training-safe-answer' : 'training-suspicious-answer',
        ),
      );
      await tester.ensureVisible(answerButton);
      await tester.tap(answerButton);
      await _pumpUi(tester);
      expect(find.text('Good call!'), findsOneWidget);

      final nextLabel = index == 4 ? 'See results' : 'Next scenario';
      final nextButton = find.text(nextLabel);
      await tester.ensureVisible(nextButton);
      await tester.tap(nextButton);
      await tester.pumpAndSettle();
    }

    expect(
      find.text('You identified 5 of 5 scenarios (100%).'),
      findsOneWidget,
    );
    await tester.tap(find.text('Practice again'));
    await tester.pumpAndSettle();
    expect(find.text('Scenario 1 of 5'), findsOneWidget);
    expect(find.text('Score: 0'), findsOneWidget);
  });
}
