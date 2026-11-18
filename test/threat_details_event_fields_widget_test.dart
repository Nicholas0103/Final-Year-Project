import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fyp_testing/threat_details.dart';

void main() {
  testWidgets('orders threat details and formats event times locally', (
    tester,
  ) async {
    const timestamp = '2026-11-18T12:42:14.000Z';
    final local = DateTime.utc(2026, 11, 18, 12, 42, 14).toLocal();
    final formattedTimestamp =
        '${local.year.toString().padLeft(4, '0')}-'
        '${local.month.toString().padLeft(2, '0')}-'
        '${local.day.toString().padLeft(2, '0')}\n'
        '${local.hour.toString().padLeft(2, '0')}:'
        '${local.minute.toString().padLeft(2, '0')}:'
        '${local.second.toString().padLeft(2, '0')}';

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ThreatDetailsSheet(
            alertKey: 'alert-1',
            attackType: 'DoS Attack',
            srcIp: '192.168.56.1',
            protocol: 'TCP',
            tier: 3,
            timestamp: timestamp,
            initialBlocked: false,
            alertData: const {
              'timestamp': timestamp,
              'last_seen': timestamp,
              'first_seen': timestamp,
              'source_ip': '192.168.56.1',
              'blocked': false,
              'tier': 3,
              'threat_name': 'DoS Attack',
            },
          ),
        ),
      ),
    );

    await tester.ensureVisible(find.text('Threat Details'));
    await tester.tap(find.text('Threat Details'));
    await tester.pumpAndSettle();

    expect(find.text(formattedTimestamp), findsNWidgets(3));

    final labels = tester
        .widgetList<Text>(find.byType(Text))
        .map((text) => text.data)
        .toList();
    expect(labels.indexOf('Threat Name'), lessThan(labels.indexOf('Tier')));
    expect(labels.indexOf('Tier'), lessThan(labels.indexOf('Blocked')));
    expect(labels.indexOf('Blocked'), lessThan(labels.indexOf('Source Ip')));
    expect(
      labels.indexOf('Source Ip'),
      lessThan(labels.indexOf('Timestamp')),
    );
  });
}
