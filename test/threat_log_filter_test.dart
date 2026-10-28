import 'package:flutter_test/flutter_test.dart';
import 'package:fyp_testing/threat_log_filter.dart';

void main() {
  group('classifyThreatLogType', () {
    test(
      'specific threat name takes precedence over legacy grouped labels',
      () {
        expect(
          classifyThreatLogType({
            'threat_name': 'Device Scanning',
            'alert_type': 'Port Scan & Recon',
          }),
          'Device scanning',
        );
        expect(
          classifyThreatLogType({
            'threat_name': 'DoS attack',
            'alert_type': 'DoS & Brute Force',
          }),
          'DoS attack',
        );
        expect(
          classifyThreatLogType({
            'threat_name': 'Password Guessing Attack',
            'alert_type': 'DoS & Brute Force',
          }),
          'Password guessing attack',
        );
      },
    );

    test(
      'ambiguous legacy grouped labels are not treated as specific threats',
      () {
        expect(
          classifyThreatLogType({'alert_type': 'Port Scan & Recon'}),
          'Others',
        );
        expect(
          classifyThreatLogType({'alert_type': 'DoS & Brute Force'}),
          'Others',
        );
      },
    );

    test('classifies each supported specific threat', () {
      const expected = {
        'Port Scanning': 'Port scanning',
        'Device Scanning': 'Device scanning',
        'Text-based scam': 'Text-based scam',
        'Phishing scam link': 'Phishing scam link',
        'DoS attack': 'DoS attack',
        'Password guessing attack': 'Password guessing attack',
      };

      for (final entry in expected.entries) {
        expect(classifyThreatLogType({'threat_name': entry.key}), entry.value);
      }
    });
  });
}
