import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gattino/screens/home_screen.dart';

void main() {
  testWidgets('Home screen renders correctly',
      (WidgetTester tester) async {

    await tester.pumpWidget(
      const MaterialApp(
        home: HomeScreen(),
      ),
    );

    expect(find.text('Tap to call your cat'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
  });

  testWidgets('About button exists',
      (WidgetTester tester) async {

    await tester.pumpWidget(
      const MaterialApp(
        home: HomeScreen(),
      ),
    );

    final aboutFinder = find.text('About');

    expect(aboutFinder, findsOneWidget);

    await tester.tap(aboutFinder);
    await tester.pumpAndSettle();
  });
}