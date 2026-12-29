import 'package:flutter/material.dart';
import 'package:tickets_app/base/res/styles/app_styles.dart';

class AppTextIcon extends StatelessWidget {
  final IconData icon;
  final String text;

  const AppTextIcon({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white,
        // High-level depth: Soft Navy shadow for a premium layered effect
        boxShadow: [
          BoxShadow(
            color: AppStyles.navy.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
        // Subtle border to define the shape against the Ivory background
        border: Border.all(
          color: AppStyles.navy.withOpacity(0.05),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Icon in Champagne Gold for a luxury accent
          Icon(
            icon,
            color: AppStyles.gold,
            size: 22,
          ),
          const SizedBox(width: 12),
          Text(
            text,
            style: AppStyles.headLineStyle4.copyWith(
              color: AppStyles.navy.withOpacity(0.7),
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          )
        ],
      ),
    );
  }
}