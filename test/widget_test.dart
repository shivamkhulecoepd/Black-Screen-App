import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:blackscreen/main.dart';

void main() {
  testWidgets('Black Screen App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const BlackScreenApp());

    // Wait for initial frame
    await tester.pump();

    // Verify that our app title is displayed
    expect(find.text('Black Screen Overlay'), findsOneWidget);
    
    // Verify that overlay control section is present
    expect(find.text('Overlay Control'), findsOneWidget);
    
    // Verify that battery statistics section is present
    expect(find.text('Battery Statistics'), findsOneWidget);
    
    // Verify that AMOLED information section is present
    expect(find.text('AMOLED Power Savings'), findsOneWidget);
  });

  testWidgets('UI elements are present', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const BlackScreenApp());

    // Wait for initial frame
    await tester.pump();

    // Verify that settings icon is present
    expect(find.byIcon(Icons.settings), findsOneWidget);
    
    // Verify that the app has a dark theme
    final scaffold = tester.widget<Scaffold>(find.byType(Scaffold));
    expect(scaffold.backgroundColor, Colors.black);
  });
}
