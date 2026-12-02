import 'package:flutter_test/flutter_test.dart';
import 'package:fyp_testing/Subpages/swipe_game.dart';

void main() {
  test(
    'selects five distinct scenarios per day without repeats in a cycle',
    () {
      final date = DateTime(2026, 11, 15);
      const categories = [
        'message',
        'message',
        'message',
        'message',
        'message',
        'email',
        'email',
        'email',
        'email',
        'email',
        'browser',
        'browser',
        'browser',
        'browser',
        'browser',
      ];
      final firstSelection = SwipeScenarioSchedule.indicesForDate(
        date,
        15,
        categories: categories,
      );
      final secondSelection = SwipeScenarioSchedule.indicesForDate(
        date,
        15,
        categories: categories,
      );
      final nextDaySelection = SwipeScenarioSchedule.indicesForDate(
        date.add(const Duration(days: 1)),
        15,
        categories: categories,
      );
      final thirdDaySelection = SwipeScenarioSchedule.indicesForDate(
        date.add(const Duration(days: 2)),
        15,
        categories: categories,
      );

      expect(firstSelection, hasLength(5));
      expect(firstSelection.toSet(), hasLength(5));
      expect(firstSelection, everyElement(inInclusiveRange(0, 14)));
      for (final category in ['message', 'email', 'browser']) {
        expect(
          firstSelection.where((index) => categories[index] == category),
          isNotEmpty,
        );
        expect(
          nextDaySelection.where((index) => categories[index] == category),
          isNotEmpty,
        );
        expect(
          thirdDaySelection.where((index) => categories[index] == category),
          isNotEmpty,
        );
      }
      expect(secondSelection, firstSelection);
      expect(
        firstSelection.toSet().intersection(nextDaySelection.toSet()),
        isEmpty,
      );
      expect(
        firstSelection.toSet().intersection(thirdDaySelection.toSet()),
        isEmpty,
      );
      expect(
        nextDaySelection.toSet().intersection(thirdDaySelection.toSet()),
        isEmpty,
      );
      expect({
        ...firstSelection,
        ...nextDaySelection,
        ...thirdDaySelection,
      }, hasLength(15));
    },
  );

  test('30 scenarios keep all three categories represented every day', () {
    final categories = [
      ...List<String>.filled(10, 'message'),
      ...List<String>.filled(10, 'email'),
      ...List<String>.filled(10, 'browser'),
    ];
    final date = DateTime.utc(2026, 12, 1);
    final daysSinceEpoch = date.difference(DateTime.utc(1970)).inDays;
    final firstDay = date.subtract(
      Duration(
        days: daysSinceEpoch % (30 ~/ SwipeScenarioSchedule.scenariosPerDay),
      ),
    );
    final cycleSelections = List.generate(
      6,
      (day) => SwipeScenarioSchedule.indicesForDate(
        firstDay.add(Duration(days: day)),
        30,
        categories: categories,
      ),
    );

    for (final selection in cycleSelections) {
      expect(selection, hasLength(5));
      expect(selection.toSet(), hasLength(5));
      expect(selection.map((index) => categories[index]).toSet(), {
        'message',
        'email',
        'browser',
      });
    }

    expect(
      cycleSelections.expand((selection) => selection).toSet(),
      hasLength(30),
    );
  });

  test('requires enough scenarios to fill a daily set', () {
    expect(
      () => SwipeScenarioSchedule.indicesForDate(DateTime(2026, 11, 15), 4),
      throwsArgumentError,
    );
  });
}
