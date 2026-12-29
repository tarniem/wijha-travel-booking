import 'package:flutter/material.dart';
import 'package:tickets_app/base/bottom_bar.dart';
import 'package:tickets_app/screens/home/all_tickets.dart';
import 'package:tickets_app/screens/profile/profile_screen.dart';
import 'package:tickets_app/screens/welcome/welcome_screen.dart';
import 'package:tickets_app/screens/welcome/logo_intro.dart'; // New file
import 'package:tickets_app/theme.dart'; // New file

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: "welcome",
      debugShowCheckedModeBanner: false,
      theme: WejhaTheme.darkTheme, // Apply the luxury theme
      routes: {
        // This route now handles the Intro -> Welcome transition
        "welcome": (context) => const AppEntry(),
        "/": (context) => const BottomNavBar(),
        "all_tickets": (context) => const AllTickets(),
        "profile": (context) => const ProfileScreen(),
      },
    );
  }
}

// Logic to switch from Cinematic Intro to Welcome Page
class AppEntry extends StatefulWidget {
  const AppEntry({super.key});

  @override
  State<AppEntry> createState() => _AppEntryState();
}

class _AppEntryState extends State<AppEntry> {
  bool _showIntro = true;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 800),
      child: _showIntro
          ? LogoIntro(onFinished: () => setState(() => _showIntro = false))
          : const WelcomeScreen(),
    );
  }
}