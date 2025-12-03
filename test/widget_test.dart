// test/widget_test.dart (CORRECT)

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:weather_mini_app/main.dart';

void main() {
  testWidgets('App loads without crashing', (WidgetTester tester) async {
    // Build the real SkyCast app.
    await tester.pumpWidget(const ProviderScope(child: SkyCastApp()));

    // Check that the main title appears.
    expect(find.text('SkyCast'), findsOneWidget);
  });
}
