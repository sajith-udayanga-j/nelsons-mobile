import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_sales_app/ui/screens/main/onboarding_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('OnboardingScreen renders all 4 slides and advances with Next', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(
      const MaterialApp(home: OnboardingScreen(isReplay: true)),
    );
    await tester.pumpAndSettle();

    // Slide 1
    expect(find.text('1 / 4'), findsOneWidget);
    expect(find.text('Smart Route & Customer Visits'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
    expect(find.text('Close'), findsOneWidget);

    // Slide 2
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('2 / 4'), findsOneWidget);
    expect(find.text('Real-Time Stock & Fast Orders'), findsOneWidget);

    // Slide 3
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('3 / 4'), findsOneWidget);
    expect(find.text('Cash, Cheques & Arrears Tracking'), findsOneWidget);

    // Slide 4
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('4 / 4'), findsOneWidget);
    expect(find.text('Instant Thermal Receipt Printing'), findsOneWidget);
    expect(find.text('Done'), findsOneWidget);
  });
}
