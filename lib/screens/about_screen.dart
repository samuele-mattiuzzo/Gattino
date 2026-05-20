// lib/screens/about_screen.dart

import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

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

                  const Text(
                    'Gattino',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1,
                      color: Color(0xFF28474C),
                    ),
                  ),

                  const SizedBox(height: 36),

                  Container(
                    width: 110,
                    height: 110,

                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),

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

                  const SizedBox(height: 32),

                  const Text(
                    'A minimalist cat recall app',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF28474C),
                    ),
                  ),

                  const SizedBox(height: 28),

                  const Text(
                    '© 2026',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF4FA7B3),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Samuele Mattiuzzo',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF4FA7B3),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    '< samumatt@gmail.com >',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF4FA7B3),
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              bottom: 24,
              left: 0,
              right: 0,

              child: IconButton(
                icon: const Icon(
                  Icons.arrow_back_rounded,
                  size: 34,
                  color: Color(0xFF4FA7B3),
                ),

                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}