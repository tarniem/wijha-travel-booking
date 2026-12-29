import 'package:flutter/material.dart';

class AppStyles {
  // Luxury Palette
  static const Color navy = Color(0xFF002366);
  static const Color gold = Color(0xFFD4AF37);
  static const Color ivory = Color(0xFFFDF5E6);
  static const Color sand = Color(0xFFF5F5F0);
  static const Color sage = Color(0xFF8A9A5B);

  static const Color textColor = Color(0xFF1A1A1A);
  static const Color secondaryTextColor = Color(0xFF5E5E5E);

  static TextStyle headLineStyle1 = const TextStyle(
      fontSize: 28, fontWeight: FontWeight.bold, color: navy, letterSpacing: -0.5);

  static TextStyle headLineStyle2 = const TextStyle(
      fontSize: 22, fontWeight: FontWeight.bold, color: navy);

  static TextStyle headLineStyle3 = const TextStyle(
      fontSize: 18, fontWeight: FontWeight.w600, color: secondaryTextColor);

  static TextStyle headLineStyle4 = const TextStyle(
      fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey);
}