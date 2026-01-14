import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fuel_control_app/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const FuelControlApp());
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
