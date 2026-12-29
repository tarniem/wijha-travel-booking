import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WejhaTheme {
  static const Color navy = Color(0xFF0B1F33);
  static const Color ivory = Color(0xFFF8F4E9);
  static const Color gold = Color(0xFFF0BC1E);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: navy,
      textTheme: GoogleFonts.alexandriaTextTheme().apply(
        bodyColor: ivory,
        displayColor: ivory,
      ),
    );
  }
}