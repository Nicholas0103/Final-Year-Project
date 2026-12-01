import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fyp_testing/System/app_colors.dart';
import 'package:fyp_testing/Pages/learn_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('learned lessons can be marked not learned and stay undone', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: LearnPage())),
    );
    await tester.pumpAndSettle();

    expect(find.text('YOUR RANK'), findsOneWidget);
    await tester.tap(find.text('Threat Library'));
    await tester.pumpAndSettle();

    expect(find.text('Threat Library'), findsNWidgets(2));
    expect(find.byKey(const ValueKey('threat-tier-1')).first, findsOneWidget);
    expect(find.text('0%'), findsNWidgets(4));

    await tester.tap(find.byKey(const ValueKey('threat-tier-1')).first);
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
    expect(find.text('What is this?'), findsOneWidget);
    expect(
      find.text(
        'Device scanning looks for active devices on a network. It can be normal admin work, but an unexpected scan may be someone mapping the network.',
      ),
      findsNothing,
    );
    await tester.tap(find.text('What is this?'));
    await tester.pumpAndSettle();
    expect(
      find.text(
        'Device scanning looks for active devices on a network. It can be normal admin work, but an unexpected scan may be someone mapping the network.',
      ),
      findsOneWidget,
    );
    await tester.tap(find.text('What do they want?'));
    await tester.pumpAndSettle();
    expect(find.text('Find devices connected to the network'), findsOneWidget);
    await tester.ensureVisible(find.text('How can I avoid it?'));
    await tester.tap(find.text('How can I avoid it?'));
    await tester.pumpAndSettle();
    expect(find.text('Keep your router and devices updated'), findsOneWidget);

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

    await tester.tap(find.text('Threat Library'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('threat-tier-1')).first);
    await tester.pumpAndSettle();
    await tester.tap(
      find.byKey(const ValueKey('threat-lesson-device-scanning')),
    );
    await tester.pumpAndSettle();

    final undoButton = find.byKey(
      const ValueKey('learned-button-device-scanning'),
    );
    expect(find.text('Undo · mark not learned'), findsOneWidget);
    await tester.ensureVisible(undoButton);
    await tester.tap(undoButton);
    await tester.pumpAndSettle();

    expect(find.text('I learned this'), findsOneWidget);
    expect(find.text('0 of 2 lessons learned'), findsOneWidget);
    await tester.tap(find.byTooltip('Threats'));
    await tester.pumpAndSettle();
    expect(find.text('0%'), findsNWidgets(4));
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Threat Library'));
    await tester.pumpAndSettle();
    expect(find.text('0%'), findsNWidgets(4));
  });

  testWidgets('rank icon opens a page that lists all ranks', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: LearnPage())),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('View all ranks and their score ranges.'));
    await tester.pumpAndSettle();

    expect(find.text('ALL RANKS'), findsOneWidget);
    expect(find.text('Digital Rookie'), findsNWidgets(2));
    expect(find.text('Cyber Scout'), findsOneWidget);
    final scoutCard = find.ancestor(
      of: find.text('Cyber Scout'),
      matching: find.byType(GestureDetector),
    );
    expect(scoutCard, findsOneWidget);
    final scoutScale = find.descendant(
      of: scoutCard,
      matching: find.byType(ScaleTransition),
    );
    await tester.tap(find.text('Cyber Scout'));
    await tester.pump(const Duration(milliseconds: 30));
    expect(tester.widget<ScaleTransition>(scoutScale).scale.value, lessThan(1));
    await tester.pumpAndSettle();
    expect(find.text('ALL RANKS'), findsOneWidget);

    await tester.drag(find.byType(ListView), const Offset(0, -600));
    await tester.pumpAndSettle();
    expect(find.text('Apex Cyber Master'), findsOneWidget);

    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.text('YOUR RANK'), findsOneWidget);
  });
}
