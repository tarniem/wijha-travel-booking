import 'package:flutter/material.dart';
import 'package:tickets_app/base/res/styles/app_styles.dart';

class Hotel extends StatelessWidget {
  final Map<String, dynamic> hotel;

  const Hotel({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Container(
      width: size.width * 0.6,
      height: 350,
      margin: const EdgeInsets.only(right: 18),
      decoration: BoxDecoration(
        color: Colors.white, // Clean white card for luxury feel
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppStyles.navy.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image Section with Premium Framing
          Container(
            height: 180,
            margin: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage("assets/images/${hotel['image']}"),
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Text Content Section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hotel['place'],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyles.headLineStyle2.copyWith(
                    color: AppStyles.navy,
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      size: 14,
                      color: AppStyles.navy.withOpacity(0.5),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      hotel['destination'],
                      style: AppStyles.headLineStyle3.copyWith(
                        color: AppStyles.navy.withOpacity(0.6),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                // Price Tag in Champagne Gold
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '\$${hotel['price']}',
                        style: AppStyles.headLineStyle2.copyWith(
                          color: AppStyles.gold,
                          fontSize: 22,
                        ),
                      ),
                      TextSpan(
                        text: ' / night',
                        style: AppStyles.headLineStyle4.copyWith(
                          color: AppStyles.navy.withOpacity(0.5),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}