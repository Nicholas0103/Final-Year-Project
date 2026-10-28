import 'package:flutter_test/flutter_test.dart';
import 'package:fyp_testing/alert_date_utils.dart';

void main() {
  group('parseAlertDate', () {
    test('prefers an edited timestamp over an existing created_at value', () {
      final date = parseAlertDate({
        'timestamp': '18/9/2026 7:05:00',
        'created_at': DateTime(2026, 9, 20).millisecondsSinceEpoch,
      });

      expect(date, DateTime(2026, 9, 18, 7, 5));
    });

    test('accepts a day-first date without a time', () {
      expect(parseAlertDate({'timestamp': '18/9/2026'}), DateTime(2026, 9, 18));
    });

    test('accepts a comma between the date and time', () {
      expect(
        parseAlertDate({'timestamp': '18/9/2026, 7:05:00'}),
        DateTime(2026, 9, 18, 7, 5),
      );
    });

    test('uses created_at when timestamp cannot be parsed', () {
      final date = DateTime(2026, 9, 18, 14);
      expect(
        parseAlertDate({
          'timestamp': 'not a date',
          'created_at': date.millisecondsSinceEpoch,
        }),
        date,
      );
    });
  });
}
