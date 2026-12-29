import 'package:flutter/material.dart';
import 'package:tickets_app/base/res/styles/app_styles.dart';

class FindTickets extends StatelessWidget {
  const FindTickets({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        // Deep Navy for a premium, authoritative action button
        color: AppStyles.navy,
        boxShadow: [
          BoxShadow(
            color: AppStyles.navy.withOpacity(0.25),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ),
      ),
      child: Center(
        child: Text(
          "Find Tickets",
          // FIX: Changed textStyle to headLineStyle3 or a generic TextStyle
          style: AppStyles.headLineStyle3.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
            letterSpacing: 1.1,
          ),
        ),
      ),
    );
  }
}