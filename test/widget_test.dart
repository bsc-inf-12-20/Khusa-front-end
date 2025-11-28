import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:khusa/screens/login_screen.dart';

void main() {
  testWidgets('LoginScreen shows welcome text', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

    final welcomeFinder = find.text('Welcome Back');

    expect(welcomeFinder, findsOneWidget);
  });
}