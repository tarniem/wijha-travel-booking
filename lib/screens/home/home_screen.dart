import 'package:fluentui_icons/fluentui_icons.dart';
import 'package:flutter/material.dart';
import 'package:tickets_app/base/res/media.dart';
import 'package:tickets_app/base/res/styles/app_styles.dart';
import 'package:tickets_app/base/utils/all_json.dart';
import 'package:tickets_app/base/widgets/ticket_view.dart';
import 'package:tickets_app/screens/home/hotel.dart';
import '../../base/widgets/app_double_text.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Premium Color Palette Constants
  static const Color navyPrimary = Color(0xFF002366);
  static const Color ivoryBackground = Color(0xFFFDF5E6);
  static const Color goldAccent = Color(0xFFD4AF37);
  static const Color sandSoft = Color(0xFFF5F5F0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ivoryBackground, // Warm Ivory Background
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        children: [
          const SizedBox(height: 40),
          _buildHeader(),
          const SizedBox(height: 25),
          _buildSearchBar(),
          const SizedBox(height: 30),
          _buildSectionHeader(
            context,
            title: "Upcoming Flights",
            actionText: "View all",
            routeName: "all_tickets",
          ),
          const SizedBox(height: 15),
          _buildHorizontalTicketList(),
          const SizedBox(height: 30),
          _buildSectionHeader(
            context,
            title: "Luxury Hotels",
            actionText: "Explore",
            routeName: "all_tickets", // Preserving existing logic
          ),
          const SizedBox(height: 15),
          _buildHorizontalHotelList(),
        ],
      ),
    );
  }

  /// Premium Greeting Header
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Good Morning",
                style: AppStyles.headLineStyle3.copyWith(
                  color: navyPrimary.withOpacity(0.7),
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "Book Your Journey",
                style: AppStyles.headLineStyle1.copyWith(
                  color: navyPrimary,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: goldAccent.withOpacity(0.3), width: 2),
              boxShadow: [
                BoxShadow(
                  color: navyPrimary.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ],
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(AppMedia.logo),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Elegant Search Bar
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: sandSoft,
          border: Border.all(color: Colors.white, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.03),
              blurRadius: 15,
              offset: const Offset(0, 5),
            )
          ],
        ),
        child: Row(
          children: [
            const Icon(
              FluentSystemIcons.ic_fluent_search_regular,
              color: goldAccent,
              size: 22,
            ),
            const SizedBox(width: 12),
            Text(
              "Where would you like to go?",
              style: AppStyles.headLineStyle4.copyWith(
                color: navyPrimary.withOpacity(0.4),
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Reusable Section Header with proper alignment
  Widget _buildSectionHeader(BuildContext context,
      {required String title, required String actionText, required String routeName}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: AppDoubleText(
        bigText: title,
        smallText: actionText,
        func: () => Navigator.pushNamed(context, routeName),
      ),
    );
  }

  /// Optimized Horizontal Ticket List
  Widget _buildHorizontalTicketList() {
    return SizedBox(
      height: 185, // Fixed height for consistency
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: ticketList.length,
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          return TicketView(ticket: ticketList[index]);
        },
      ),
    );
  }

  /// Optimized Horizontal Hotel List
  Widget _buildHorizontalHotelList() {
    return SizedBox(
      height: 320, // Adjusted for premium card aspect ratio
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: hotelList.take(3).length,
        separatorBuilder: (context, index) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          return Hotel(hotel: hotelList[index]);
        },
      ),
    );
  }
}