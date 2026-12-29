import 'package:flutter/material.dart';
import 'package:tickets_app/theme.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image with Ken Burns (Simplified for stability)
          Positioned.fill(
            child: Image.asset(
              'assets/images/slide1.jpg',
              fit: BoxFit.cover,
            ),
          ),
          // Navy Gradient Overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, WejhaTheme.navy.withOpacity(0.9)],
                ),
              ),
            ),
          ),
          // Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(40.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    "وِجهة",
                    textAlign: TextAlign.right,
                    style: TextStyle(fontSize: 48, color: WejhaTheme.gold, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    "طيرانك وفندقك في مكان واحد",
                    textAlign: TextAlign.right,
                    style: TextStyle(fontSize: 18, color: WejhaTheme.ivory),
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: () => Navigator.pushReplacementNamed(context, "/"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: WejhaTheme.gold,
                      foregroundColor: WejhaTheme.navy,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                    ),
                    child: const Text("ابدأ رحلتك", style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}