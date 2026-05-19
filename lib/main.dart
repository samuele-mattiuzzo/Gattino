import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const GattinoApp());
}

class GattinoApp extends StatelessWidget {
  const GattinoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gattino',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFD7F3F4),
        fontFamily: 'Roboto',
      ),
      home: const SplashScreen(),
    );
  }
}