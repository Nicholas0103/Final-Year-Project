import 'package:flutter_test/flutter_test.dart';
import 'package:fyp_testing/System/threat_log_filter.dart';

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
          'Device Scanning',
        );
        expect(
          classifyThreatLogType({
            'threat_name': 'DoS attack',
            'alert_type': 'DoS & Brute Force',
          }),
          'DoS Attack',
        );
        expect(
          classifyThreatLogType({
            'threat_name': 'Password Guessing Attack',
            'alert_type': 'DoS & Brute Force',
          }),
          'Password Guessing Attack',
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
        'Port Scanning': 'Port Scanning',
        'Device Scanning': 'Device Scanning',
        'Text-based scam': 'Text-Based Scam',
        'Phishing scam link': 'Phishing Scam Link',
        'DoS attack': 'DoS Attack',
        'Password guessing attack': 'Password Guessing Attack',
      };

      for (final entry in expected.entries) {
        expect(classifyThreatLogType({'threat_name': entry.key}), entry.value);
      }
    });

    test('matches selected type filters without case sensitivity', () {
      final dosAlert = {'threat_name': 'DoS attack'};

      expect(matchesThreatLogTypeFilter(dosAlert, {'DoS Attack'}), isTrue);
      expect(matchesThreatLogTypeFilter(dosAlert, {'DoS attack'}), isTrue);
      expect(matchesThreatLogTypeFilter(dosAlert, {'Port Scanning'}), isFalse);
      expect(matchesThreatLogTypeFilter(dosAlert, {}), isTrue);
    });
  });
}
