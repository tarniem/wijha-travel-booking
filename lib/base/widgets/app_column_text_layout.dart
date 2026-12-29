import 'package:flutter/material.dart';
import 'package:tickets_app/base/res/styles/app_styles.dart';

class AppColumnTextLayout extends StatelessWidget {
  final String topText;
  final String bottomText;
  final CrossAxisAlignment align;
  final bool? isColor;

  const AppColumnTextLayout({
    super.key,
    required this.topText,
    required this.bottomText,
    this.isColor,
    this.align = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: align,
      children: [
        // Top Text: The "Value" (e.g., Passenger Name or Gate Number)
        Text(
          topText,
          style: AppStyles.headLineStyle3.copyWith(
            // Premium Logic: Navy for light backgrounds, White for dark backgrounds
            color: (isColor ?? false) ? AppStyles.navy : Colors.white,
            fontWeight: FontWeight.bold,
          ),
          textAlign: _getTextAlign(),
        ),
        const SizedBox(height: 5), // Reduced from 20px for a tighter, professional look
        // Bottom Text: The "Label" (e.g., "Passenger" or "Gate")
        Text(
          bottomText,
          style: AppStyles.headLineStyle4.copyWith(
            // Muted Sage/Navy for light backgrounds, soft white for dark
            color: (isColor ?? false)
                ? AppStyles.navy.withOpacity(0.6)
                : Colors.white.withOpacity(0.8),
            letterSpacing: 0.5,
          ),
          textAlign: _getTextAlign(),
        ),
      ],
    );
  }

  /// Helper to ensure text alignment matches the column alignment
  TextAlign _getTextAlign() {
    if (align == CrossAxisAlignment.end) return TextAlign.end;
    if (align == CrossAxisAlignment.center) return TextAlign.center;
    return TextAlign.start;
  }
}