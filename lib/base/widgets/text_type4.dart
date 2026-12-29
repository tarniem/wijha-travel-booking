import 'package:flutter/material.dart';
import 'package:tickets_app/base/res/styles/app_styles.dart';

class TextType4 extends StatelessWidget {
  final String text;
  final TextAlign align;
  final bool? isColor;

  const TextType4({
    super.key,
    required this.text,
    this.align = TextAlign.start,
    this.isColor,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: align,
      style: AppStyles.headLineStyle4.copyWith(
        // Premium Logic:
        // If isColor is true (Light Theme/Ivory), use a muted Navy for elegance.
        // If isColor is false/null (Dark Theme/Navy), use a soft white opacity.
        color: (isColor ?? false)
            ? AppStyles.navy.withOpacity(0.6)
            : Colors.white.withOpacity(0.8),
        // Luxury tracking: slightly increased spacing for better legibility at small sizes
        letterSpacing: 0.3,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}