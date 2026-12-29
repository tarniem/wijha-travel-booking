import 'package:flutter/material.dart';
import 'package:tickets_app/base/res/styles/app_styles.dart';
import 'package:tickets_app/base/utils/all_json.dart';
import 'package:tickets_app/base/widgets/ticket_view.dart';

class AllTickets extends StatelessWidget {
  const AllTickets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Warm Ivory background for a sophisticated, paper-like feel
      backgroundColor: AppStyles.ivory,
      appBar: _buildAppBar(context),
      body: SafeArea(
        child: ListView.separated(
          // Generous padding to give the luxury cards "room to breathe"
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
          itemCount: ticketList.length,
          // Consistent luxury spacing between boarding passes
          separatorBuilder: (context, index) => const SizedBox(height: 24),
          itemBuilder: (context, index) {
            // Explicitly cast to Map to avoid type errors
            final Map<String, dynamic> ticket = ticketList[index];
            return _buildTicketItem(ticket);
          },
        ),
      ),
    );
  }

  /// A refined, transparent AppBar that maintains the luxury aesthetic
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(
          Icons.arrow_back_ios_new,
          color: AppStyles.gold,
          size: 20,
        ),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        "All Tickets",
        style: AppStyles.headLineStyle2.copyWith(
          color: AppStyles.navy,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.8,
        ),
      ),
      centerTitle: true,
    );
  }

  /// Wraps the TicketView in a premium container with soft depth
  Widget _buildTicketItem(Map<String, dynamic> ticket) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppStyles.navy.withOpacity(0.1),
            blurRadius: 25,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: TicketView(
        ticket: ticket,
        // Set to true so the ticket expands to fill the container width
        wholeScreen: true,
        // isColor: true triggers the Light/Gold theme
        isColor: true,
      ),
    );
  }
}