import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:convert_pro/main.dart';

void main() {
  testWidgets('Simple Converter smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MaterialApp(home: MyConverter()));

    // Verify that the title is present.
    expect(find.text('Simple Converter'), findsOneWidget);

    // Verify initial category
    expect(find.text('Temperature'), findsOneWidget);

    // Enter a value to convert
    await tester.enterText(find.byType(TextField), '100');
    await tester.pump();

    // Verify result (100 C to F is 212.00)
    expect(find.text('212.00 Fahrenheit'), findsOneWidget);

    // Change category to USD to LBP
    // Find the category dropdown and change it
    await tester.tap(find.text('Temperature'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('USD to LBP').last);
    await tester.pumpAndSettle();

    // Enter 1 USD
    await tester.enterText(find.byType(TextField), '1');
    await tester.pump();

    // Verify result (1 USD to LBP is 89500.00)
    expect(find.text('89500.00 LBP'), findsOneWidget);
  });
}
