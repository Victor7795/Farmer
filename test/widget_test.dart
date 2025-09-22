// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:khedut_sahayak/main.dart';
import 'package:khedut_sahayak/theme/theme_provider.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    // Create a ThemeProvider for testing
    final themeProvider = ThemeProvider();
    
    // Build our app with the required provider context
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: themeProvider,
        child: const KhedutSahayApp(),
      ),
    );

    // Wait for the app to load
    await tester.pumpAndSettle();

    // Verify that the app loads without crashing
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
