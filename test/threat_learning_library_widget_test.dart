import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fyp_testing/app_colors.dart';
import 'package:fyp_testing/learn_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('marking a lesson learned updates and persists tier progress', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: LearnPage())),
    );

    await tester.tap(find.text('Explore threat lessons'));
    await tester.pumpAndSettle();

    expect(find.text('Threat Lessons'), findsOneWidget);
    expect(find.byKey(const ValueKey('threat-tier-1')), findsOneWidget);
    expect(find.text('0%'), findsNWidgets(3));

    await tester.tap(find.byKey(const ValueKey('threat-tier-1')));
    await tester.pumpAndSettle();
    final deviceScanningCard = find.byKey(
      const ValueKey('threat-lesson-device-scanning'),
    );
    expect(deviceScanningCard, findsOneWidget);
    final unlearnedCardMaterial = tester.widget<Material>(
      find
          .ancestor(of: deviceScanningCard, matching: find.byType(Material))
          .first,
    );
    expect(unlearnedCardMaterial.color, AppColors.colorFF222633);

    await tester.tap(
      find.byKey(const ValueKey('threat-lesson-device-scanning')),
    );
    await tester.pumpAndSettle();
    expect(find.text('What it is'), findsOneWidget);

    final learnedButton = find.byKey(
      const ValueKey('learned-button-device-scanning'),
    );
    await tester.ensureVisible(learnedButton);
    await tester.tap(learnedButton);
    await tester.pumpAndSettle();

    expect(find.text('1 of 2 lessons learned'), findsOneWidget);
    expect(find.text('Learned'), findsOneWidget);
    final learnedCardMaterial = tester.widget<Material>(
      find
          .ancestor(of: deviceScanningCard, matching: find.byType(Material))
          .first,
    );
    expect(
      learnedCardMaterial.color,
      AppColors.colorFF153D2C.withValues(alpha: 0.72),
    );

    await tester.tap(find.byTooltip('All tiers'));
    await tester.pumpAndSettle();
    expect(find.text('50%'), findsOneWidget);

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Explore threat lessons'));
    await tester.pumpAndSettle();

    expect(find.text('50%'), findsOneWidget);
  });
}
