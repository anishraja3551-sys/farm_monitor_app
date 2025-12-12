import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:farm_monitor_app/main.dart';

void main() {
  testWidgets('FarmMonitorApp smoke test', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const FarmMonitorApp());

    // Check if AppBar title exists
    expect(find.text('Farm Dashboard'), findsOneWidget);

    // Check if Temperature, pH, Oxygen cards exist
    expect(find.text('Temperature'), findsOneWidget);
    expect(find.text('pH'), findsOneWidget);
    expect(find.text('Oxygen'), findsOneWidget);
  });
}
