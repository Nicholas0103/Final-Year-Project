import 'package:flutter_test/flutter_test.dart';
import 'package:fyp_testing/System/alert_date_utils.dart';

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

    test('converts UTC ISO timestamps to local time', () {
      final expected = DateTime.utc(2026, 11, 18, 12, 19, 59, 422).toLocal();

      expect(
        parseAlertDate({'timestamp': '2026-11-18T12:19:59.422Z'}),
        expected,
      );
    });

    test('formats UTC timestamps as local date and time on separate lines', () {
      final local = DateTime.utc(2026, 11, 18, 12, 42, 14).toLocal();
      final expected =
          '${local.year.toString().padLeft(4, '0')}-'
          '${local.month.toString().padLeft(2, '0')}-'
          '${local.day.toString().padLeft(2, '0')}\n'
          '${local.hour.toString().padLeft(2, '0')}:'
          '${local.minute.toString().padLeft(2, '0')}:'
          '${local.second.toString().padLeft(2, '0')}';

      expect(
        formatAlertDateTime('2026-11-18T12:42:14.000Z'),
        expected,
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
