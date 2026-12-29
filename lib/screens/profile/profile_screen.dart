// lib/screens/profile/profile_screen.dart

import 'package:flutter/material.dart';
import 'package:tickets_app/base/res/styles/app_styles.dart';
import 'package:tickets_app/base/widgets/app_column_text_layout.dart';
import 'package:tickets_app/screens/widgets/app_text_icon.dart';
import 'package:tickets_app/screens/widgets/find_tickets.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Simple state to demonstrate the UI transition
  bool isLoggedIn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.ivory,
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          const SizedBox(height: 60),
          isLoggedIn ? _buildProfileHeader() : _buildLoginHeader(),
          const SizedBox(height: 40),

          if (isLoggedIn) ...[
            _buildMilesCard(),
            const SizedBox(height: 25),
            _buildAccumulatedMilesSection(),
          ] else ...[
            _buildLoginFields(),
          ],

          const SizedBox(height: 30),
          _buildActionList(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  /// Header for Logged In users
  Widget _buildProfileHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 86,
          height: 86,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: AppStyles.navy.withOpacity(0.1),
                blurRadius: 10,
                offset: const Offset(0, 5),
              )
            ],
            image: const DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage("assets/images/img_1.png"),
            ),
          ),
        ),
        const SizedBox(width: 15),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Premium Member", style: AppStyles.headLineStyle1.copyWith(color: AppStyles.navy)),
            Text("New York", style: AppStyles.headLineStyle4.copyWith(color: AppStyles.navy.withOpacity(0.5))),
            const SizedBox(height: 8),
            _buildGoldBadge(),
          ],
        ),
        const Spacer(),
        TextButton(
          onPressed: () => setState(() => isLoggedIn = false),
          child: Text("Log out", style: AppStyles.headLineStyle4.copyWith(color: AppStyles.gold, fontWeight: FontWeight.bold)),
        )
      ],
    );
  }

  /// Header for Logged Out users
  Widget _buildLoginHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Welcome,", style: AppStyles.headLineStyle1.copyWith(color: AppStyles.navy, fontSize: 32)),
        Text("Sign in to view your bookings", style: AppStyles.headLineStyle3.copyWith(color: AppStyles.navy.withOpacity(0.5))),
      ],
    );
  }

  /// Login Input Fields
  Widget _buildLoginFields() {
    return Column(
      children: [
        const AppTextIcon(icon: Icons.email_outlined, text: "Email Address"),
        const SizedBox(height: 15),
        const AppTextIcon(icon: Icons.lock_outline_rounded, text: "Password"),
        const SizedBox(height: 30),
        GestureDetector(
          onTap: () => setState(() => isLoggedIn = true),
          child: const FindTickets(), // Reusing the premium button
        ),
      ],
    );
  }

  /// Miles Reward Card
  Widget _buildMilesCard() {
    return Stack(
      children: [
        Container(
          height: 90,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppStyles.navy,
            borderRadius: BorderRadius.circular(20),
          ),
        ),
        Positioned(
          right: -45,
          top: -40,
          child: Container(
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(width: 18, color: const Color(0xFF264853)),
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
          child: Row(
            children: [
              const CircleAvatar(backgroundColor: Colors.white, child: Icon(Icons.lightbulb_rounded, color: AppStyles.navy)),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("New Award!", style: AppStyles.headLineStyle2.copyWith(color: Colors.white, fontSize: 18)),
                  Text("You have 95 flights this year", style: AppStyles.headLineStyle4.copyWith(color: Colors.white.withOpacity(0.8))),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }

  /// Accumulated Miles Section
  Widget _buildAccumulatedMilesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Accumulated miles", style: AppStyles.headLineStyle2.copyWith(color: AppStyles.navy)),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: AppStyles.navy.withOpacity(0.05), blurRadius: 15)],
          ),
          child: const Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppColumnTextLayout(topText: "192 045", bottomText: "Miles", isColor: true),
                  AppColumnTextLayout(topText: "Airline CO", bottomText: "Received from", align: CrossAxisAlignment.end, isColor: true),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// General Settings/Actions List
  Widget _buildActionList() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("General", style: AppStyles.headLineStyle2.copyWith(color: AppStyles.navy, fontSize: 20)),
        const SizedBox(height: 15),
        _buildActionTile(Icons.person_outline, "Profile Settings"),
        _buildActionTile(Icons.notifications_none_rounded, "Notifications"),
        _buildActionTile(Icons.credit_card_rounded, "Payment Methods"),
        _buildActionTile(Icons.help_outline_rounded, "Support Center"),
      ],
    );
  }

  Widget _buildActionTile(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppStyles.gold, size: 22),
          const SizedBox(width: 15),
          Text(title, style: AppStyles.headLineStyle3.copyWith(color: AppStyles.navy, fontSize: 16)),
          const Spacer(),
          Icon(Icons.arrow_forward_ios, color: AppStyles.navy.withOpacity(0.3), size: 14),
        ],
      ),
    );
  }

  Widget _buildGoldBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(100),
        color: AppStyles.gold.withOpacity(0.15),
        border: Border.all(color: AppStyles.gold.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.shield, color: AppStyles.gold, size: 15),
          const SizedBox(width: 5),
          Text("Gold Status", style: AppStyles.headLineStyle4.copyWith(color: AppStyles.gold, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}