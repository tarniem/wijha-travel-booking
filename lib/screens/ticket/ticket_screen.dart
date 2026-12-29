// lib/screens/ticket/ticket_screen.dart
import 'package:flutter/material.dart';
import 'package:barcode_widget/barcode_widget.dart'; // Requires barcode_widget package
import 'package:tickets_app/base/res/styles/app_styles.dart';
import 'package:tickets_app/base/utils/all_json.dart';
import 'package:tickets_app/base/widgets/ticket_view.dart';
import 'package:tickets_app/screens/search/widgets/app_ticket_tabs.dart';
class TicketScreen extends StatelessWidget {
  const TicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppStyles.ivory,
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            children: [
              const SizedBox(height: 60),
              Text("Your Boarding Passes", style: AppStyles.headLineStyle1),
              const SizedBox(height: 25),
              const AppTicketTabs(text1: "Upcoming", text2: "History"),
              const SizedBox(height: 30),

              // The "Active" Ticket
              _buildDetailedTicket(),

              const SizedBox(height: 25),
              // Secondary Ticket Preview
              TicketView(ticket: ticketList[1], isColor: true),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailedTicket() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppStyles.navy.withOpacity(0.05), blurRadius: 30)],
      ),
      child: Column(
        children: [
          TicketView(ticket: ticketList[0], isColor: true),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildDetailRow("Passenger", "Flutter Dev", "Passport", "A2441121"),
                const Divider(height: 40, thickness: 0.5),
                _buildDetailRow("Booking Code", "B7721L", "Class", "Business"),
                const SizedBox(height: 30),
                // Premium Barcode
                Container(
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: AppStyles.sand,
                  ),
                  child: BarcodeWidget(
                    barcode: Barcode.code128(),
                    data: 'https://premium-travel.com/ticket/123',
                    drawText: false,
                    color: AppStyles.navy,
                    width: double.infinity,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String t1, String b1, String t2, String b2) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _column(t1, b1),
        _column(t2, b2, alignEnd: true),
      ],
    );
  }

  Widget _column(String top, String bottom, {bool alignEnd = false}) => Column(
    crossAxisAlignment: alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
    children: [
      Text(top, style: AppStyles.headLineStyle4),
      Text(bottom, style: AppStyles.headLineStyle3.copyWith(color: AppStyles.navy)),
    ],
  );
}