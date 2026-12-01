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

  test('requires enough scenarios to fill a daily set', () {
    expect(
      () => SwipeScenarioSchedule.indicesForDate(DateTime(2026, 11, 15), 4),
      throwsArgumentError,
    );
  });
}
