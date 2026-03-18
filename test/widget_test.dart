import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:moviemafia/main.dart';

void main() {
  testWidgets('Splash screen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MovieMafiaApp());

    // Verify that the splash screen text is present.
    expect(find.text('MOVIE MAFIA'), findsOneWidget);
  });
}
