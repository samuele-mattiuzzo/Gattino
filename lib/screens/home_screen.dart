// lib/screens/home_screen.dart

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

import 'about_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final AudioPlayer player = AudioPlayer();

  double scale = 1.0;

  Future<void> playSound() async {

    setState(() {
      scale = 0.96;
    });

    await player.play(
      AssetSource('sounds/cat_call.mp3'),
    );

    await Future.delayed(
      const Duration(milliseconds: 120),
    );

    setState(() {
      scale = 1.0;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFD7F3F4),

      body: SafeArea(
        child: Stack(
          children: [

            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  AnimatedScale(
                    duration: const Duration(milliseconds: 120),
                    scale: scale,

                    child: GestureDetector(
                      onTap: playSound,

                      child: Container(
                        width: 220,
                        height: 220,

                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(42),

                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF9CE5E8),
                              Color(0xFF6FCFD4),
                            ],
                          ),

                          boxShadow: const [

                            BoxShadow(
                              color: Colors.white70,
                              offset: Offset(-10, -10),
                              blurRadius: 18,
                            ),

                            BoxShadow(
                              color: Colors.black12,
                              offset: Offset(10, 10),
                              blurRadius: 18,
                            ),
                          ],
                        ),

                        child: Center(
                          child: Image.asset(
                            'assets/logo/logo.png',
                            width: 110,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    'Tap!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF28474C),
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              bottom: 28,
              left: 0,
              right: 0,

              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AboutScreen(),
                    ),
                  );
                },

                child: const Text(
                  'About',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF4FA7B3),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}