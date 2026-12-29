import 'package:flutter/material.dart';
import 'package:tickets_app/base/res/media.dart';
import 'package:tickets_app/base/res/styles/app_styles.dart';
import 'package:tickets_app/base/widgets/app_double_text.dart';
import 'package:tickets_app/screens/search/widgets/app_ticket_tabs.dart';
import 'package:tickets_app/screens/widgets/app_text_icon.dart';
import 'package:tickets_app/screens/widgets/find_tickets.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.ivory, // Premium Ivory Background
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        children: [
          const SizedBox(height: 40),
          Text(
            "Where shall we\ntake you?",
            style: AppStyles.headLineStyle1.copyWith(
              fontSize: 32,
              color: AppStyles.navy,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 25),
          const AppTicketTabs(text1: "Airline Tickets", text2: "Hotels"),
          const SizedBox(height: 25),
          const AppTextIcon(icon: Icons.flight_takeoff_rounded, text: "Departure"),
          const SizedBox(height: 15),
          const AppTextIcon(icon: Icons.flight_land_rounded, text: "Arrival"),
          const SizedBox(height: 25),
          const FindTickets(),
          const SizedBox(height: 40),
          AppDoubleText(
            bigText: 'Special Offers',
            smallText: 'View all',
            func: () => Navigator.pushNamed(context, "all_tickets"),
          ),
          const SizedBox(height: 20),
          _buildPromotionGrid(context),
        ],
      ),
    );
  }

  Widget _buildPromotionGrid(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Left Promotion Card: The "Editorial" Look
        Expanded(
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppStyles.navy.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 190,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    image: DecorationImage(
                      image: AssetImage(AppMedia.planeSits),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  "20% Discount on early bookings. Limited offer.",
                  style: AppStyles.headLineStyle2.copyWith(
                    fontSize: 18,
                    color: AppStyles.navy,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        // Right Promotion Column
        Expanded(
          child: Column(
            children: [
              // Survey Card
              _buildSurveyCard(size),
              const SizedBox(height: 16),
              // "Take Love" Card
              _buildLoveCard(size),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSurveyCard(Size size) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: const Color(0xFF3AB8B8), // Muted Sage/Teal
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Exclusive\nRewards",
                style: AppStyles.headLineStyle2.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Complete our guest survey for instant travel credits.",
                style: AppStyles.headLineStyle3.copyWith(
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
        // Sophisticated Watermark Circle
        Positioned(
          right: -40,
          top: -40,
          child: Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                width: 18,
                color: const Color(0xFF189999).withOpacity(0.5),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoveCard(Size size) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: AppStyles.gold, // Champagne Gold
      ),
      child: Column(
        children: [
          Text(
            "Traveler's Choice",
            style: AppStyles.headLineStyle2.copyWith(
              color: Colors.white,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 10),
          RichText(
            text: const TextSpan(
              style: TextStyle(fontSize: 28),
              children: [
                TextSpan(text: '📍'),
                TextSpan(text: '✈️'),
                TextSpan(text: '🏨'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}