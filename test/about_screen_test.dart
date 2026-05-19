import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gattino/screens/about_screen.dart';

void main() {
  testWidgets('About screen shows app info',
      (WidgetTester tester) async {

    await tester.pumpWidget(
      const MaterialApp(
        home: AboutScreen(),
      ),
    );

    expect(find.text('Gattino'), findsOneWidget);

    expect(
      find.text('A minimalist cat recall app'),
      findsOneWidget,
    );

    expect(find.text('© 2026'), findsOneWidget);

    expect(find.text('Samuele Mattiuzzo'), findsOneWidget);
  });

  testWidgets('Back button exists',
      (WidgetTester tester) async {

    await tester.pumpWidget(
      const MaterialApp(
        home: AboutScreen(),
      ),
    );

    expect(find.byIcon(Icons.arrow_back), findsOneWidget);
  });
}