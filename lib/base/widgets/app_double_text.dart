import 'package:flutter/material.dart';
import 'package:tickets_app/base/res/styles/app_styles.dart';

class AppDoubleText extends StatelessWidget {
  final String bigText;
  final String smallText;
  final VoidCallback func;
  final bool isColor;

  const AppDoubleText({
    super.key,
    required this.bigText,
    required this.smallText,
    required this.func,
    this.isColor = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          bigText,
          style: AppStyles.headLineStyle2.copyWith(
            // If isColor is true, we are on the Ivory background, so use Navy text
            color: isColor ? AppStyles.navy : Colors.white,
            letterSpacing: -0.5,
          ),
        ),
        InkWell(
          onTap: func,
          // Adding a small padding to the hit area for better UX
          child: Padding(
            padding: const EdgeInsets.all(4.0),
            child: Text(
              smallText,
              // FIX: Changed textStyle to headLineStyle4 to match the design system
              style: AppStyles.headLineStyle4.copyWith(
                color: AppStyles.gold, // Champagne Gold accent
                fontWeight: FontWeight.w600,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}