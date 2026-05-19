import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:gattino/screens/splash_screen.dart';

void main() {
  testWidgets('Splash screen shows title and subtitle',
      (WidgetTester tester) async {

    await tester.pumpWidget(
      const MaterialApp(
        home: SplashScreen(),
      ),
    );

    expect(find.text('Gattino'), findsOneWidget);
    expect(find.text('call your cat'), findsOneWidget);
  });
}